import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'daily_providers.dart';
import 'data/daily.dart';

/// Local notifications — bina server/internet, phone ke andar hi schedule.
/// Schedule (user ka design):
///  1) Subah (default 7:00) — Aaj ka Kadam + vyaktigat line (roz, repeating)
///  2) Shaam (default 19:00) — SIRF jab aaj ka kaam adhura ho
///     (one-shot; har app-khulne par haal dekhkar dobara tay hota hai)
///  3) Exam milestone — 30/15/7/1 din pehle (subah ke samay par)
///  4) Hafte me ek baar — Field of the Week (Somvaar)
///  + Wapas-bulana silsila: +2 din 🙁, +4 din 😠, +8 din 😡 (one-shot,
///    har khulne par cancel/reset)
/// Samay aur on/off poori tarah user ke haath me (Aaj page se).
/// Har plugin call try/catch me — test ya purane phone par kabhi crash nahi.
class NotificationsService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static const _channelId = 'raasta_daily';
  static const _channelName = 'Raasta — Daily reminders';

  static const _idMorning = 101;
  static const _idEvening = 102;
  static const _idWeekly = 301;
  static const _idMilestoneBase = 200;
  static const _idComebackBase = 400;

  static Future<void> init() async {
    try {
      tzdata.initializeTimeZones();
      // App Bharat-kendrit hai; samay IST par bandha hai.
      tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      const settings = InitializationSettings(android: android);
      await _plugin.initialize(settings);
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
      _ready = true;
    } catch (_) {
      _ready = false;
    }
  }

  static tz.TZDateTime _at(DateTime day, int h, int m) {
    final d = DateTime(day.year, day.month, day.day, h, m);
    return tz.TZDateTime.from(d, tz.local);
  }

  static NotificationDetails _details() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: 'Study reminders, exam countdown and Field of the Week',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        icon: '@mipmap/ic_launcher',
      ),
    );
  }

  static Future<void> _schedule(int id, NotifText text, tz.TZDateTime when,
      {DateTimeComponents? repeat}) async {
    await _plugin.zonedSchedule(
      id,
      text.title,
      text.body,
      when,
      _details(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: repeat,
    );
  }

  /// Poora schedule vartamaan haalat se dobara banao.
  /// [personal] — goal/step/stage ki vyaktigat jankari (providers se).
  static Future<void> refreshAll(
    DailyState daily, {
    required bool en,
    String? goalName,
    String? nextStep,
    bool isBoardStage = false,
    String? weeklyFieldName,
  }) async {
    if (!_ready) return;
    try {
      final now = DateTime.now();

      // --- Subah (repeating daily) ---
      await _plugin.cancel(_idMorning);
      if (daily.notifOn && daily.morningOn) {
        var when = _at(now, daily.morningH, daily.morningM);
        if (!when.isAfter(tz.TZDateTime.now(tz.local))) {
          when = when.add(const Duration(days: 1));
        }
        await _schedule(
          _idMorning,
          morningText(
              en: en,
              goalName: goalName,
              nextStep: nextStep,
              isBoardStage: isBoardStage,
              streak: daily.streak),
          when,
          repeat: DateTimeComponents.time,
        );
      }

      // --- Shaam (one-shot; sirf adhura kaam ho to) ---
      await _plugin.cancel(_idEvening);
      if (daily.notifOn && daily.eveningOn) {
        final pending = daily.tasksFor(now).where((t) => !t.done).toList();
        if (daily.todayIncomplete) {
          var when = _at(now, daily.eveningH, daily.eveningM);
          if (!when.isAfter(tz.TZDateTime.now(tz.local))) {
            when = when.add(const Duration(days: 1));
          }
          await _schedule(
            _idEvening,
            eveningText(
                en: en,
                pendingThing: pending.isNotEmpty ? pending.first.title : nextStep,
                streak: daily.streak),
            when,
          );
        }
      }

      // --- Exam milestones 30/15/7/1 ---
      for (var i = 0; i < 4; i++) {
        await _plugin.cancel(_idMilestoneBase + i);
      }
      if (daily.notifOn && daily.examAlertsOn && daily.examDate != null) {
        const marks = [30, 15, 7, 1];
        for (var i = 0; i < marks.length; i++) {
          final day = daily.examDate!.subtract(Duration(days: marks[i]));
          final when = _at(day, daily.morningH, daily.morningM);
          if (when.isAfter(tz.TZDateTime.now(tz.local))) {
            await _schedule(
              _idMilestoneBase + i,
              milestoneText(
                  en: en, daysLeft: marks[i], examName: daily.examName.isEmpty ? null : daily.examName),
              when,
            );
          }
        }
      }

      // --- Hafte ka field (Somvaar, repeating weekly) ---
      await _plugin.cancel(_idWeekly);
      if (daily.notifOn && daily.weeklyOn && weeklyFieldName != null) {
        var day = dayOnly(now);
        while (day.weekday != DateTime.monday ||
            !_at(day, daily.morningH, daily.morningM)
                .isAfter(tz.TZDateTime.now(tz.local))) {
          day = day.add(const Duration(days: 1));
        }
        await _schedule(
          _idWeekly,
          weeklyFieldText(en: en, fieldName: weeklyFieldName),
          _at(day, daily.morningH, daily.morningM),
          repeat: DateTimeComponents.dayOfWeekAndTime,
        );
      }

      // --- Wapas-bulana silsila (+2/+4/+8 din) ---
      for (var i = 0; i < 3; i++) {
        await _plugin.cancel(_idComebackBase + i);
      }
      if (daily.notifOn) {
        const gaps = [2, 4, 8];
        for (var i = 0; i < gaps.length; i++) {
          final day = dayOnly(now).add(Duration(days: gaps[i]));
          await _schedule(
            _idComebackBase + i,
            comebackText(en: en, daysAway: gaps[i]),
            _at(day, daily.morningH, daily.morningM),
          );
        }
      }
    } catch (_) {
      // Notification na bane to bhi app chalta rahe.
    }
  }

  static Future<void> cancelEverything() async {
    try {
      await _plugin.cancelAll();
    } catch (_) {}
  }
}
