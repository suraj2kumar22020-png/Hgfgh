import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/app_database.dart';
import 'data/catalog.dart';
import 'data/node.dart';
import 'data/profile.dart';
import 'data/roadmap_repository.dart';
import 'i18n/strings.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// ---------------- Theme mode (Dark default; pasand DB setting me save) ----------------

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final AppDatabase db;
  ThemeModeNotifier(this.db) : super(ThemeMode.dark) {
    load();
  }

  Future<void> load() async {
    final v = await db.getSetting('theme_mode');
    if (!mounted) return; // dispose ke baad state likhna galti hai
    if (v == 'light') state = ThemeMode.light;
    if (v == 'dark') state = ThemeMode.dark;
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await db.setSetting(
        'theme_mode', mode == ThemeMode.light ? 'light' : 'dark');
  }

  Future<void> toggle() =>
      setMode(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
}

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.watch(databaseProvider));
});

final seedDataProvider = FutureProvider<SeedData>((ref) async {
  final raw = await rootBundle.loadString('assets/data/roadmap_data.json');
  return SeedData.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
});

// ---------------- Bhasha (pehli screen par chunav; poora app usi me) ----------------

class LanguageNotifier extends StateNotifier<AppLang?> {
  final AppDatabase db;
  LanguageNotifier(this.db) : super(null) {
    load();
  }

  Future<void> load() async {
    final v = await db.getSetting('app_language');
    if (!mounted) return;
    if (v != null) state = langFromCode(v);
  }

  Future<void> setLang(AppLang lang) async {
    state = lang;
    await db.setSetting('app_language', lang.code);
  }
}

/// null = abhi bhasha chuni hi nahi (pehli screen wahi hai).
final languageProvider =
    StateNotifierProvider<LanguageNotifier, AppLang?>((ref) {
  return LanguageNotifier(ref.watch(databaseProvider));
});

/// UI shabd chuni hui bhasha me (chunav se pehle Hindi).
final stringsProvider = Provider<S>((ref) {
  return S(ref.watch(languageProvider) ?? AppLang.hi);
});

// ---------------- 250-field catalog (Home/Search) ----------------

final catalogProvider = FutureProvider<FieldCatalog>((ref) async {
  final raw = await rootBundle.loadString('assets/data/field_catalog.json');
  return FieldCatalog.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
});

// ---------------- Mera Goal (chuna hua field) ----------------

class GoalNotifier extends StateNotifier<String?> {
  final AppDatabase db;
  GoalNotifier(this.db) : super(null) {
    load();
  }

  Future<void> load() async {
    final v = await db.getSetting('my_goal_field');
    if (!mounted) return;
    if (v != null && v.isNotEmpty) state = v;
  }

  Future<void> setGoal(String fieldId) async {
    state = fieldId;
    await db.setSetting('my_goal_field', fieldId);
  }

  Future<void> clearGoal() async {
    state = null;
    await db.setSetting('my_goal_field', '');
  }
}

final goalProvider = StateNotifierProvider<GoalNotifier, String?>((ref) {
  return GoalNotifier(ref.watch(databaseProvider));
});

/// App ki taiyaari: bundle data DB me (sirf naya version ho to).
final appReadyProvider = FutureProvider<void>((ref) async {
  final seed = await ref.watch(seedDataProvider.future);
  final db = ref.watch(databaseProvider);
  await db.importSeedIfNewer(seed);
});

/// Graph hamesha DB se banta hai — Local DB hi sach ka srot (v4 §13).
final graphProvider = FutureProvider<RoadmapGraph>((ref) async {
  await ref.watch(appReadyProvider.future);
  final db = ref.watch(databaseProvider);
  final seed = await ref.watch(seedDataProvider.future);
  final nodes = await db.loadAllNodes();
  return RoadmapGraph(SeedData(dataVersion: seed.dataVersion, nodes: nodes));
});

// ---------------- Profiles ----------------

class ProfilesState {
  final List<ChildProfile> profiles;
  final String? activeId;
  final bool loaded;
  const ProfilesState(
      {this.profiles = const [], this.activeId, this.loaded = false});

  ChildProfile? get active {
    for (final p in profiles) {
      if (p.id == activeId) return p;
    }
    return profiles.isEmpty ? null : profiles.first;
  }
}

class ProfilesNotifier extends StateNotifier<ProfilesState> {
  final AppDatabase db;
  ProfilesNotifier(this.db) : super(const ProfilesState()) {
    load();
  }

  Future<void> load() async {
    final rows = await db.select(db.profiles).get();
    final activeId = await db.getSetting('active_profile_id');
    if (!mounted) return;
    state = ProfilesState(
      profiles: rows
          .map((r) => ChildProfile(
                id: r.id,
                name: r.name,
                colorValue: r.colorValue,
                stageId: r.stageId,
                stateCode: r.stateCode,
              ))
          .toList(),
      activeId: activeId,
      loaded: true,
    );
  }

  Future<ChildProfile> create(String name, int colorValue) async {
    final id = 'p${DateTime.now().millisecondsSinceEpoch}';
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.into(db.profiles).insert(ProfilesCompanion.insert(
          id: id,
          name: name,
          colorValue: colorValue,
          createdAt: now,
        ));
    await db.setSetting('active_profile_id', id);
    await load();
    return state.profiles.firstWhere((p) => p.id == id);
  }

  Future<void> switchActive(String id) async {
    await db.setSetting('active_profile_id', id);
    if (!mounted) return;
    state = ProfilesState(
        profiles: state.profiles, activeId: id, loaded: true);
  }

  Future<void> setStage(String profileId, String stageId) async {
    await (db.update(db.profiles)..where((t) => t.id.equals(profileId)))
        .write(ProfilesCompanion(stageId: Value(stageId)));
    await load();
  }

  Future<void> delete(String id) async {
    await (db.delete(db.profiles)..where((t) => t.id.equals(id))).go();
    await (db.delete(db.myPaths)..where((t) => t.profileId.equals(id))).go();
    await (db.delete(db.stepProgress)..where((t) => t.profileId.equals(id)))
        .go();
    await (db.delete(db.documents)..where((t) => t.profileId.equals(id))).go();
    if (state.activeId == id) {
      await db.setSetting('active_profile_id', '');
    }
    await load();
  }
}

final profilesProvider =
    StateNotifierProvider<ProfilesNotifier, ProfilesState>((ref) {
  return ProfilesNotifier(ref.watch(databaseProvider));
});

// ---------------- Plans + progress (active profile) ----------------

class PlanSlot {
  final String careerId;
  final String courseId;
  const PlanSlot({required this.careerId, required this.courseId});
}

class PlansState {
  final PlanSlot? planA;
  final PlanSlot? planB;
  final Set<String> doneSteps;
  final Set<String> doneDocs;
  const PlansState(
      {this.planA, this.planB, this.doneSteps = const {}, this.doneDocs = const {}});
}

class PlansNotifier extends StateNotifier<PlansState> {
  final AppDatabase db;
  final String profileId;
  PlansNotifier(this.db, this.profileId) : super(const PlansState()) {
    load();
  }

  Future<void> load() async {
    final paths =
        await (db.select(db.myPaths)..where((t) => t.profileId.equals(profileId)))
            .get();
    PlanSlot? a, b;
    for (final r in paths) {
      final slot = PlanSlot(careerId: r.careerId, courseId: r.courseId);
      if (r.slot == 'A') a = slot;
      if (r.slot == 'B') b = slot;
    }
    final prog = await (db.select(db.stepProgress)
          ..where((t) => t.profileId.equals(profileId) & t.done.equals(true)))
        .get();
    final docs = await (db.select(db.documents)
          ..where((t) => t.profileId.equals(profileId) & t.done.equals(true)))
        .get();
    if (!mounted) return;
    state = PlansState(
      planA: a,
      planB: b,
      doneSteps: prog.map((r) => r.nodeId).toSet(),
      doneDocs: docs.map((r) => r.docId).toSet(),
    );
  }

  Future<void> savePlan(String slot, String careerId, String courseId) async {
    await db.into(db.myPaths).insertOnConflictUpdate(MyPathsCompanion.insert(
          profileId: profileId,
          slot: slot,
          careerId: careerId,
          courseId: courseId,
          savedAt: DateTime.now().millisecondsSinceEpoch,
        ));
    await load();
  }

  Future<void> toggleStep(String nodeId) async {
    final done = !state.doneSteps.contains(nodeId);
    await db.into(db.stepProgress).insertOnConflictUpdate(
          StepProgressCompanion.insert(
            profileId: profileId,
            nodeId: nodeId,
            done: Value(done),
            doneAt: Value(done ? DateTime.now().millisecondsSinceEpoch : null),
          ),
        );
    await load();
  }

  Future<void> toggleDoc(String docId) async {
    final done = !state.doneDocs.contains(docId);
    await db.into(db.documents).insertOnConflictUpdate(
          DocumentsCompanion.insert(
            profileId: profileId,
            docId: docId,
            done: Value(done),
          ),
        );
    await load();
  }
}

final plansProvider = StateNotifierProvider<PlansNotifier, PlansState>((ref) {
  final activeId = ref.watch(profilesProvider).active?.id ?? '';
  return PlansNotifier(ref.watch(databaseProvider), activeId);
});

// ---------------- Tree navigation (Raaste tab ka stack) ----------------

class TreeNavNotifier extends StateNotifier<List<String>> {
  TreeNavNotifier() : super(const ['root']);

  void push(String id) {
    if (state.last == id) return;
    state = [...state, id];
  }

  void pop() {
    if (state.length > 1) state = state.sublist(0, state.length - 1);
  }

  void popTo(int index) {
    if (index >= 0 && index < state.length) {
      state = state.sublist(0, index + 1);
    }
  }

  void openDoor(String doorId) {
    state = ['root', doorId];
  }

  /// Root se node tak ka poora stack (Mera Raasta se seedha kholne ke liye).
  void openPath(List<String> ids) {
    if (ids.isNotEmpty) state = ids;
  }

  void reset() => state = const ['root'];
}

final treeNavProvider =
    StateNotifierProvider<TreeNavNotifier, List<String>>((ref) {
  return TreeNavNotifier();
});

/// Aaj ka Kadam — plan se nikla agla chhota kaam (v4 F7).
/// Bhasha ka pakka niyam: en ho to sirf English, hi ho to sirf Hindi —
/// isiliye [en] param anivaarya hai (pehle yah hamesha Hindi lautata tha,
/// yahi English mode me 'आधार कार्ड तैयार करो' ghusne ki jad thi).
String? aajKaKadam(RoadmapGraph graph, PlansState plans, {required bool en}) {
  final a = plans.planA;
  if (a != null) {
    for (final s in graph.stepsOf(a.courseId)) {
      if (!plans.doneSteps.contains(s.id)) {
        return en
            ? (s.nameEn ?? s.nameHi ?? 'Next step')
            : (s.nameHi ?? s.nameEn ?? 'अगला कदम');
      }
    }
    return en
        ? 'All Plan A steps are done — congratulations!'
        : 'Plan A के सारे कदम पूरे — बधाई!';
  }
  for (final d in docDefs) {
    if (!plans.doneDocs.contains(d.id)) {
      return en ? 'Get your ${d.labelEn} ready' : '${d.labelHi} तैयार करो';
    }
  }
  return null;
}
