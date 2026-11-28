import 'dart:convert';

/// Daily system ka shudh logic — Aaj page, streak, exam countdown,
/// notifications ki samagri aur Field of the Week.
/// Koi plugin/DB nahi — isiliye seedha test ho sakta hai.

// ---------------- Din / samay ke helper ----------------

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

DateTime dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Exam tak bache hue din (aaj = 0).
int daysToExam(DateTime exam, DateTime now) =>
    dayOnly(exam).difference(dayOnly(now)).inDays;

/// Padhai streak: aaj ya kal tak lagatar padhe hue din.
/// (Aaj abhi na padha ho to streak kal tak ki gin-ti hai — tooti nahi.)
int currentStreak(Set<String> studiedDays, DateTime now) {
  var cursor = dayOnly(now);
  if (!studiedDays.contains(dayKey(cursor))) {
    cursor = cursor.subtract(const Duration(days: 1));
  }
  var streak = 0;
  while (studiedDays.contains(dayKey(cursor))) {
    streak++;
    cursor = cursor.subtract(const Duration(days: 1));
  }
  return streak;
}

/// Pichhli baar app khulne ke baad beete hue poore din.
int daysSinceOpen(DateTime? lastOpen, DateTime now) {
  if (lastOpen == null) return 0;
  return dayOnly(now).difference(dayOnly(lastOpen)).inDays;
}

// ---------------- Daily tasks / routine (user ke khud ke) ----------------

class DailyTask {
  final String id;
  final String title;
  final String dateKey; // kis din ka task (yyyy-mm-dd)
  final bool done;
  const DailyTask(
      {required this.id,
      required this.title,
      required this.dateKey,
      this.done = false});

  DailyTask copyWith({bool? done}) =>
      DailyTask(id: id, title: title, dateKey: dateKey, done: done ?? this.done);

  Map<String, dynamic> toJson() =>
      {'id': id, 'title': title, 'date': dateKey, 'done': done};

  static DailyTask? fromJson(Map<String, dynamic> j) {
    final id = j['id'] as String?;
    final title = j['title'] as String?;
    final date = j['date'] as String?;
    if (id == null || title == null || date == null) return null;
    return DailyTask(
        id: id, title: title, dateKey: date, done: j['done'] as bool? ?? false);
  }
}

class RoutineItem {
  final String id;
  final String time; // 'HH:mm'
  final String title;
  const RoutineItem({required this.id, required this.time, required this.title});

  Map<String, dynamic> toJson() => {'id': id, 'time': time, 'title': title};

  static RoutineItem? fromJson(Map<String, dynamic> j) {
    final id = j['id'] as String?;
    final time = j['time'] as String?;
    final title = j['title'] as String?;
    if (id == null || time == null || title == null) return null;
    return RoutineItem(id: id, time: time, title: title);
  }
}

String encodeTasks(List<DailyTask> tasks) =>
    jsonEncode(tasks.map((t) => t.toJson()).toList());

List<DailyTask> decodeTasks(String? raw) {
  if (raw == null || raw.isEmpty) return const [];
  try {
    final list = jsonDecode(raw) as List;
    return list
        .map((e) => DailyTask.fromJson((e as Map).cast<String, dynamic>()))
        .whereType<DailyTask>()
        .toList();
  } catch (_) {
    return const [];
  }
}

String encodeRoutine(List<RoutineItem> items) =>
    jsonEncode(items.map((t) => t.toJson()).toList());

List<RoutineItem> decodeRoutine(String? raw) {
  if (raw == null || raw.isEmpty) return const [];
  try {
    final list = jsonDecode(raw) as List;
    return list
        .map((e) => RoutineItem.fromJson((e as Map).cast<String, dynamic>()))
        .whereType<RoutineItem>()
        .toList()
      ..sort((a, b) => a.time.compareTo(b.time));
  } catch (_) {
    return const [];
  }
}

// ---------------- Field of the Week ----------------

/// Hafte ke number se ghumta hua field — har hafte ek naya.
/// [fieldIds] taiyaar (ready) fields ki soochi; khaali ho to null.
String? fieldOfTheWeek(List<String> fieldIds, DateTime now) {
  if (fieldIds.isEmpty) return null;
  final startOfYear = DateTime(now.year, 1, 1);
  final week = (dayOnly(now).difference(startOfYear).inDays ~/ 7) +
      (now.year - 2026) * 52;
  return fieldIds[week % fieldIds.length];
}

// ---------------- Exam sujhav (class ke hisaab se) ----------------

/// Board pariksha aam taur par Feb me hoti hai — agla Feb 15 sujhav.
DateTime? suggestedExamDate(String? stageId, DateTime now) {
  if (stageId == 'stage.9_10' || stageId == 'stage.11_12') {
    var d = DateTime(now.year, 2, 15);
    if (!d.isAfter(dayOnly(now))) d = DateTime(now.year + 1, 2, 15);
    return d;
  }
  return null;
}

// ---------------- Notification samagri (vyaktigat + emoji bhav) ----------------

class NotifText {
  final String title;
  final String body;
  const NotifText(this.title, this.body);
}

/// Subah — Aaj ka Kadam + goal/stage ke hisaab se vyaktigat line.
/// Streak achha ho to smile/party emoji, warna halki protsaahan wali.
NotifText morningText({
  required bool en,
  String? goalName,
  String? nextStep,
  bool isBoardStage = false,
  int streak = 0,
}) {
  final emoji = streak >= 7 ? '🎉' : (streak >= 3 ? '😊' : '💧');
  if (en) {
    final parts = <String>[];
    if (nextStep != null) parts.add("Today's step: $nextStep");
    if (goalName != null) parts.add('Goal: $goalName');
    if (isBoardStage) parts.add('Board exam prep counts every day.');
    return NotifText('$emoji Aaj ka Kadam',
        parts.isEmpty ? 'Open Raasta and take your next step.' : parts.join(' • '));
  }
  final parts = <String>[];
  if (nextStep != null) parts.add('Aaj ka kadam: $nextStep');
  if (goalName != null) parts.add('Goal: $goalName');
  if (isBoardStage) parts.add('Board ki taiyaari me har din gin-ti hai.');
  return NotifText('$emoji आज का कदम',
      parts.isEmpty ? 'Raasta kholo aur apna agla kadam badhao.' : parts.join(' • '));
}

/// Shaam — sirf tab jab aaj ka kaam adhura ho (schedule taraf se shart).
NotifText eveningText({required bool en, String? pendingThing, int streak = 0}) {
  if (en) {
    return NotifText(
      '🌙 A little left for today',
      pendingThing != null
          ? 'Still pending: $pendingThing. A few minutes now keeps your streak alive.'
          : "Today's study is not marked yet. A few minutes now keeps your streak alive.",
    );
  }
  return NotifText(
    '🌙 आज का थोड़ा काम बाकी है',
    pendingThing != null
        ? 'अभी बाकी है: $pendingThing। कुछ मिनट अभी — streak बनी रहेगी।'
        : 'आज की पढ़ाई अभी दर्ज नहीं है। कुछ मिनट अभी — streak बनी रहेगी।',
  );
}

/// Exam milestone — 30/15/7/1 din. Bhav: shaant → protsaahan → chetaavni → aag.
NotifText milestoneText(
    {required bool en, required int daysLeft, String? examName}) {
  final name = examName ?? (en ? 'Exam' : 'परीक्षा');
  final emoji = switch (daysLeft) {
    >= 30 => '😊',
    >= 15 => '👍',
    >= 7 => '😟',
    _ => '🔥',
  };
  if (en) {
    return NotifText('$emoji $daysLeft days to $name',
        'Keep the daily steps going — small progress every day wins.');
  }
  return NotifText('$emoji $name में $daysLeft दिन बाकी',
      'रोज़ के छोटे कदम जारी रखो — यही जीत की कुंजी है।');
}

/// Hafte ka field — halka, jigyasa wala.
NotifText weeklyFieldText({required bool en, required String fieldName}) {
  if (en) {
    return NotifText('🌟 Field of the Week: $fieldName',
        'See the full step-by-step path for $fieldName — it takes a minute.');
  }
  return NotifText('🌟 इस हफ़्ते का क्षेत्र: $fieldName',
      '$fieldName का पूरा कदम-दर-कदम रास्ता देखो — बस एक मिनट लगेगा।');
}

/// Wapas bulana — kitne din se app nahi khula, us hisaab se bhav:
/// 2 din: halka naraz 🙁 • 4 din: gussa 😠 + streak chetaavni • 8 din: sakht 😡
NotifText comebackText({required bool en, required int daysAway}) {
  if (daysAway >= 7) {
    return en
        ? const NotifText('😡 A whole week away!',
            'Your goal is waiting and your streak is gone. Open Raasta today — restart small.')
        : const NotifText('😡 पूरा हफ़्ता हो गया!',
            'तुम्हारा goal इंतज़ार कर रहा है और streak टूट गई। आज Raasta खोलो — छोटे से फिर शुरू करो।');
  }
  if (daysAway >= 3) {
    return en
        ? const NotifText('😠 Missing for days',
            'Your streak will break. Open Raasta for two minutes and save it.')
        : const NotifText('😠 कई दिन से गायब हो',
            'तुम्हारी streak टूटने वाली है। दो मिनट के लिए Raasta खोलो और उसे बचा लो।');
  }
  return en
      ? const NotifText('🙁 We missed you yesterday',
          'Your next step is waiting in Raasta.')
      : const NotifText('🙁 कल तुम आए नहीं',
          'तुम्हारा अगला कदम Raasta में इंतज़ार कर रहा है।');
}
