import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';

import 'data/app_database.dart';

/// Data backup — goal, profiles, plans, progress, tasks, streak,
/// settings: sab ek JSON file me. Internet nahi lagta (file share/pick
/// native pul se hota hai). 'data_version" setting jaanboojh kar
/// bahar rakhi hai — woh seed-data ki hisaab-kitab hai, user ka data nahi.
class BackupService {
  final AppDatabase db;
  const BackupService(this.db);

  static const skipSettings = {'data_version'};

  Future<Map<String, dynamic>> exportData() async {
    final settings = <String, String>{};
    for (final r in await db.select(db.settings).get()) {
      if (skipSettings.contains(r.key)) continue;
      settings[r.key] = r.value;
    }
    final profiles = await db.select(db.profiles).get();
    final paths = await db.select(db.myPaths).get();
    final progress = await db.select(db.stepProgress).get();
    final docs = await db.select(db.documents).get();
    return {
      'app': 'raasta',
      'backup_version': 1,
      'exported_at': DateTime.now().toIso8601String(),
      'settings': settings,
      'profiles': [
        for (final r in profiles)
          {
            'id': r.id,
            'name': r.name,
            'color_value': r.colorValue,
            'stage_id': r.stageId,
            'state_code': r.stateCode,
            'created_at': r.createdAt,
          }
      ],
      'my_paths': [
        for (final r in paths)
          {
            'profile_id': r.profileId,
            'slot': r.slot,
            'career_id': r.careerId,
            'course_id': r.courseId,
            'saved_at': r.savedAt,
          }
      ],
      'step_progress': [
        for (final r in progress)
          {
            'profile_id': r.profileId,
            'node_id': r.nodeId,
            'done': r.done,
            'done_at': r.doneAt,
          }
      ],
      'documents': [
        for (final r in docs)
          {'profile_id': r.profileId, 'doc_id': r.docId, 'done': r.done}
      ],
    };
  }

  Future<File> exportToFile() async {
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}/raasta_backup.json');
    await f.writeAsString(jsonEncode(await exportData()));
    return f;
  }

  /// File se restore. Galat file par false — data ko haath nahi lagta.
  Future<bool> importFromFile(File file) async {
    Map<String, dynamic> j;
    try {
      j = (jsonDecode(await file.readAsString()) as Map)
          .cast<String, dynamic>();
    } catch (_) {
      return false;
    }
    if (j['app'] != 'raasta' || j['backup_version'] != 1) return false;
    final settings = (j['settings'] as Map?)?.cast<String, dynamic>();
    final profiles = (j['profiles'] as List?) ?? const [];
    final paths = (j['my_paths'] as List?) ?? const [];
    final progress = (j['step_progress'] as List?) ?? const [];
    final docs = (j['documents'] as List?) ?? const [];
    if (settings == null) return false;

    await db.transaction(() async {
      await db.delete(db.stepProgress).go();
      await db.delete(db.documents).go();
      await db.delete(db.myPaths).go();
      await db.delete(db.profiles).go();
      for (final e in settings.entries) {
        if (skipSettings.contains(e.key)) continue;
        await db.setSetting(e.key, '${e.value}');
      }
      for (final p in profiles) {
        final m = (p as Map).cast<String, dynamic>();
        await db.into(db.profiles).insert(ProfilesCompanion.insert(
              id: m['id'] as String,
              name: m['name'] as String,
              colorValue: (m['color_value'] as num).toInt(),
              createdAt: (m['created_at'] as num).toInt(),
              stageId: Value(m['stage_id'] as String?),
              stateCode: Value(m['state_code'] as String?),
            ));
      }
      for (final p in paths) {
        final m = (p as Map).cast<String, dynamic>();
        await db.into(db.myPaths).insert(MyPathsCompanion.insert(
              profileId: m['profile_id'] as String,
              slot: m['slot'] as String,
              careerId: m['career_id'] as String,
              courseId: m['course_id'] as String,
              savedAt: (m['saved_at'] as num).toInt(),
            ));
      }
      for (final p in progress) {
        final m = (p as Map).cast<String, dynamic>();
        await db.into(db.stepProgress).insert(StepProgressCompanion.insert(
              profileId: m['profile_id'] as String,
              nodeId: m['node_id'] as String,
              done: Value(m['done'] as bool? ?? false),
              doneAt: Value((m['done_at'] as num?)?.toInt()),
            ));
      }
      for (final p in docs) {
        final m = (p as Map).cast<String, dynamic>();
        await db.into(db.documents).insert(DocumentsCompanion.insert(
              profileId: m['profile_id'] as String,
              docId: m['doc_id'] as String,
              done: Value(m['done'] as bool? ?? false),
            ));
      }
    });
    return true;
  }
}
