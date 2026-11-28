import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/app_database.dart';
import 'data/daily.dart';
import 'providers.dart';

/// Aaj (daily) system ki haalat — sab kuch DB settings me save hota hai,
/// taaki bina internet ke bhi sab chale aur koi schema badlav na pade.
class DailyState {
  final bool loaded;
  final DateTime? examDate;
  final String examName;
  final List<DailyTask> tasks;
  final List<RoutineItem> routine;
  final Set<String> studiedDays;
  final Set<String> visitDays;
  final DateTime? lastOpen;
  final bool notifOn;
  final bool morningOn;
  final bool eveningOn;
  final bool weeklyOn;
  final bool examAlertsOn;
  final int morningH;
  final int morningM;
  final int eveningH;
  final int eveningM;

  const DailyState({
    this.loaded = false,
    this.examDate,
    this.examName = '',
    this.tasks = const [],
    this.routine = const [],
    this.studiedDays = const {},
    this.visitDays = const {},
    this.lastOpen,
    this.notifOn = true,
    this.morningOn = true,
    this.eveningOn = true,
    this.weeklyOn = true,
    this.examAlertsOn = true,
    this.morningH = 7,
    this.morningM = 0,
    this.eveningH = 19,
    this.eveningM = 0,
  });

  DailyState copyWith({
    bool? loaded,
    DateTime? examDate,
    bool clearExam = false,
    String? examName,
    List<DailyTask>? tasks,
    List<RoutineItem>? routine,
    Set<String>? studiedDays,
    Set<String>? visitDays,
    DateTime? lastOpen,
    bool? notifOn,
    bool? morningOn,
    bool? eveningOn,
    bool? weeklyOn,
    bool? examAlertsOn,
    int? morningH,
    int? morningM,
    int? eveningH,
    int? eveningM,
  }) {
    return DailyState(
      loaded: loaded ?? this.loaded,
      examDate: clearExam ? null : (examDate ?? this.examDate),
      examName: examName ?? this.examName,
      tasks: tasks ?? this.tasks,
      routine: routine ?? this.routine,
      studiedDays: studiedDays ?? this.studiedDays,
      visitDays: visitDays ?? this.visitDays,
      lastOpen: lastOpen ?? this.lastOpen,
      notifOn: notifOn ?? this.notifOn,
      morningOn: morningOn ?? this.morningOn,
      eveningOn: eveningOn ?? this.eveningOn,
      weeklyOn: weeklyOn ?? this.weeklyOn,
      examAlertsOn: examAlertsOn ?? this.examAlertsOn,
      morningH: morningH ?? this.morningH,
      morningM: morningM ?? this.morningM,
      eveningH: eveningH ?? this.eveningH,
      eveningM: eveningM ?? this.eveningM,
    );
  }

  int get streak => currentStreak(studiedDays, DateTime.now());
  bool get studiedToday => studiedDays.contains(dayKey(DateTime.now()));

  List<DailyTask> tasksFor(DateTime d) =>
      tasks.where((t) => t.dateKey == dayKey(d)).toList();

  /// Aaj ka kaam adhura hai? (shaam ke reminder ki shart)
  bool get todayIncomplete {
    if (!studiedToday) return true;
    return tasksFor(DateTime.now()).any((t) => !t.done);
  }
}

class DailyNotifier extends StateNotifier<DailyState> {
  final AppDatabase db;
  DailyNotifier(this.db) : super(const DailyState()) {
    load();
  }

  Set<String> _daySet(String? raw) {
    if (raw == null || raw.isEmpty) return {};
    return raw.split(',').where((e) => e.isNotEmpty).toSet();
  }

  Future<void> load() async {
    final examRaw = await db.getSetting('exam_date');
    state = DailyState(
      loaded: true,
      examDate: examRaw != null && examRaw.isNotEmpty
          ? DateTime.tryParse(examRaw)
          : null,
      examName: await db.getSetting('exam_name') ?? '',
      tasks: decodeTasks(await db.getSetting('daily_tasks')),
      routine: decodeRoutine(await db.getSetting('daily_routine')),
      studiedDays: _daySet(await db.getSetting('studied_days')),
      visitDays: _daySet(await db.getSetting('visit_days')),
      lastOpen: DateTime.tryParse(await db.getSetting('last_open') ?? ''),
      notifOn: (await db.getSetting('notif_on')) != '0',
      morningOn: (await db.getSetting('notif_morning_on')) != '0',
      eveningOn: (await db.getSetting('notif_evening_on')) != '0',
      weeklyOn: (await db.getSetting('notif_weekly_on')) != '0',
      examAlertsOn: (await db.getSetting('notif_exam_on')) != '0',
      morningH: int.tryParse(await db.getSetting('notif_morning_h') ?? '') ?? 7,
      morningM: int.tryParse(await db.getSetting('notif_morning_m') ?? '') ?? 0,
      eveningH: int.tryParse(await db.getSetting('notif_evening_h') ?? '') ?? 19,
      eveningM: int.tryParse(await db.getSetting('notif_evening_m') ?? '') ?? 0,
    );
  }

  Future<void> _saveDays(String key, Set<String> days) async {
    // Sirf pichhle 400 din rakho — setting halki rahe.
    final sorted = days.toList()..sort();
    final trimmed =
        sorted.length > 400 ? sorted.sublist(sorted.length - 400) : sorted;
    await db.setSetting(key, trimmed.join(','));
  }

  /// App khula — visit दर्ज + last_open ताज़ा.
  Future<void> recordVisit() async {
    final now = DateTime.now();
    final visits = {...state.visitDays, dayKey(now)};
    state = state.copyWith(visitDays: visits, lastOpen: now);
    await _saveDays('visit_days', visits);
    await db.setSetting('last_open', now.toIso8601String());
  }

  Future<void> markStudiedToday() async {
    final days = {...state.studiedDays, dayKey(DateTime.now())};
    state = state.copyWith(studiedDays: days);
    await _saveDays('studied_days', days);
  }

  Future<void> unmarkStudiedToday() async {
    final days = {...state.studiedDays}..remove(dayKey(DateTime.now()));
    state = state.copyWith(studiedDays: days);
    await _saveDays('studied_days', days);
  }

  Future<void> setExam(DateTime? date, String name) async {
    state = state.copyWith(
        examDate: date, examName: name, clearExam: date == null);
    await db.setSetting(
        'exam_date', date != null ? dayKey(date) : '');
    await db.setSetting('exam_name', name);
  }

  Future<void> addTask(String title, DateTime date) async {
    final task = DailyTask(
      id: 't${DateTime.now().millisecondsSinceEpoch}',
      title: title.trim(),
      dateKey: dayKey(date),
    );
    final tasks = [...state.tasks, task];
    state = state.copyWith(tasks: tasks);
    await db.setSetting('daily_tasks', encodeTasks(tasks));
  }

  Future<void> toggleTask(String id) async {
    final tasks = [
      for (final t in state.tasks)
        if (t.id == id) t.copyWith(done: !t.done) else t
    ];
    state = state.copyWith(tasks: tasks);
    await db.setSetting('daily_tasks', encodeTasks(tasks));
  }

  Future<void> deleteTask(String id) async {
    final tasks = state.tasks.where((t) => t.id != id).toList();
    state = state.copyWith(tasks: tasks);
    await db.setSetting('daily_tasks', encodeTasks(tasks));
  }

  Future<void> addRoutine(String time, String title) async {
    final item = RoutineItem(
      id: 'r${DateTime.now().millisecondsSinceEpoch}',
      time: time,
      title: title.trim(),
    );
    final routine = [...state.routine, item]
      ..sort((a, b) => a.time.compareTo(b.time));
    state = state.copyWith(routine: routine);
    await db.setSetting('daily_routine', encodeRoutine(routine));
  }

  Future<void> deleteRoutine(String id) async {
    final routine = state.routine.where((r) => r.id != id).toList();
    state = state.copyWith(routine: routine);
    await db.setSetting('daily_routine', encodeRoutine(routine));
  }

  Future<void> setNotifFlags({
    bool? on,
    bool? morning,
    bool? evening,
    bool? weekly,
    bool? exam,
    int? morningH,
    int? morningM,
    int? eveningH,
    int? eveningM,
  }) async {
    state = state.copyWith(
      notifOn: on,
      morningOn: morning,
      eveningOn: evening,
      weeklyOn: weekly,
      examAlertsOn: exam,
      morningH: morningH,
      morningM: morningM,
      eveningH: eveningH,
      eveningM: eveningM,
    );
    final s = state;
    await db.setSetting('notif_on', s.notifOn ? '1' : '0');
    await db.setSetting('notif_morning_on', s.morningOn ? '1' : '0');
    await db.setSetting('notif_evening_on', s.eveningOn ? '1' : '0');
    await db.setSetting('notif_weekly_on', s.weeklyOn ? '1' : '0');
    await db.setSetting('notif_exam_on', s.examAlertsOn ? '1' : '0');
    await db.setSetting('notif_morning_h', '${s.morningH}');
    await db.setSetting('notif_morning_m', '${s.morningM}');
    await db.setSetting('notif_evening_h', '${s.eveningH}');
    await db.setSetting('notif_evening_m', '${s.eveningM}');
  }
}

final dailyProvider =
    StateNotifierProvider<DailyNotifier, DailyState>((ref) {
  return DailyNotifier(ref.watch(databaseProvider));
});
