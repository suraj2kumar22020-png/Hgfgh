import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/daily_providers.dart';
import '../../core/data/daily.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widget_update.dart';
import '../../core/widgets/water_card.dart';

/// Aaj — roz wala page: exam countdown, streak, aaj ka kadam,
/// aaj/kal ke khud ke tasks, apni routine, aur notification ki setting.
/// Sab user ke haath me — khud chune, khud bhare.
class DailyScreen extends ConsumerWidget {
  const DailyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final daily = ref.watch(dailyProvider);
    final theme = Theme.of(context);

    if (!daily.loaded) {
      return const WaterScaffold(
          body: Center(child: CircularProgressIndicator()));
    }

    final now = DateTime.now();
    final tomorrow = now.add(const Duration(days: 1));
    final todayTasks = daily.tasksFor(now);
    final tomorrowTasks = daily.tasksFor(tomorrow);
    final graph = ref.watch(graphProvider).value;
    final plans = ref.watch(plansProvider);
    final kadam = graph != null ? aajKaKadam(graph, plans, en: en) : null;

    // Field of the Week
    final catalog = ref.watch(catalogProvider).value;
    String? fotwName;
    String? fotwId;
    if (catalog != null) {
      final ids = [for (final f in catalog.fields) if (f.ready) f.id];
      fotwId = fieldOfTheWeek(ids, now);
      if (fotwId != null) fotwName = catalog.byId(fotwId)?.name(en);
    }

    return WaterScaffold(
      appBar: AppBar(title: Text(en ? 'Today' : 'आज')),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 28),
        children: [
          // ---------- Exam countdown ----------
          _ExamCard(daily: daily, en: en),
          // ---------- Streak + aaj padha? ----------
          WaterCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(daily.streak >= 3 ? '🎉' : '🔥',
                      style: const TextStyle(fontSize: 34)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          en
                              ? '${daily.streak} day study streak'
                              : '${daily.streak} दिन की पढ़ाई streak',
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          daily.studiedToday
                              ? (en ? 'Studied today — great!' : 'आज पढ़ाई हो गई — शाबाश!')
                              : (en
                                  ? 'Not marked yet today'
                                  : 'आज की पढ़ाई अभी दर्ज नहीं'),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (daily.studiedToday)
                    OutlinedButton(
                      onPressed: () async {
                        await ref
                            .read(dailyProvider.notifier)
                            .unmarkStudiedToday();
                        await refreshDailySystems(ref);
                      },
                      child: Text(en ? 'Undo' : 'वापस'),
                    )
                  else
                    GradientButton(
                      label: en ? 'I studied' : 'पढ़ाई हुई',
                      icon: AppIcons.check,
                      onPressed: () async {
                        await ref.read(dailyProvider.notifier).markStudiedToday();
                        await refreshDailySystems(ref);
                      },
                    ),
                ],
              ),
            ),
          ),
          // ---------- Mahine ka Progress Card ----------
          WaterCard(
            onTap: () => context.push('/progress'),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.emoji_events_rounded,
                      color: AppColors.aquaDeep, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(s.viewProgressCard,
                        style: theme.textTheme.titleMedium),
                  ),
                  const Icon(AppIcons.forward, color: AppColors.aqua),
                ],
              ),
            ),
          ),
          // ---------- Aaj ka Kadam ----------
          if (kadam != null)
            WaterCard(
              onTap: () =>
                  StatefulNavigationShell.of(context).goBranch(2),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(AppIcons.step,
                        color: AppColors.aquaDeep, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(en ? "Today's Step" : 'आज का कदम',
                              style: theme.textTheme.titleMedium),
                          Text(kadam, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    const Icon(AppIcons.forward, color: AppColors.aqua),
                  ],
                ),
              ),
            ),
          // ---------- Aaj ke tasks ----------
          _TaskSection(
            title: en ? "Today's tasks" : 'आज के काम',
            tasks: todayTasks,
            date: now,
            en: en,
          ),
          // ---------- Kal ke tasks ----------
          _TaskSection(
            title: en ? "Tomorrow's tasks" : 'कल के काम',
            tasks: tomorrowTasks,
            date: tomorrow,
            en: en,
          ),
          // ---------- Meri routine ----------
          _RoutineSection(daily: daily, en: en),
          // ---------- Field of the Week ----------
          if (fotwName != null && fotwId != null)
            WaterCard(
              onTap: () => context.push('/roadmap/$fotwId'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Text('🌟', style: TextStyle(fontSize: 26)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(en ? 'Field of the Week' : 'इस हफ़्ते का क्षेत्र',
                              style: theme.textTheme.titleMedium),
                          Text(fotwName, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    const Icon(AppIcons.forward, color: AppColors.aqua),
                  ],
                ),
              ),
            ),
          // ---------- Notifications ----------
          _NotifSection(daily: daily, en: en),
        ],
      ),
    );
  }
}

// ---------------- Exam countdown card ----------------

class _ExamCard extends ConsumerWidget {
  const _ExamCard({required this.daily, required this.en});
  final DailyState daily;
  final bool en;

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    final profile = ref.read(profilesProvider).active;
    final suggested = suggestedExamDate(profile?.stageId, DateTime.now());
    final initial = daily.examDate ?? suggested ?? DateTime.now().add(const Duration(days: 90));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 1500)),
    );
    if (picked != null) {
      await ref.read(dailyProvider.notifier).setExam(
          picked, daily.examName.isEmpty ? (en ? 'Board Exam' : 'बोर्ड परीक्षा') : daily.examName);
      await refreshDailySystems(ref);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profile = ref.watch(profilesProvider).active;
    final suggested = suggestedExamDate(profile?.stageId, DateTime.now());
    final left =
        daily.examDate != null ? daysToExam(daily.examDate!, DateTime.now()) : null;

    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(AppIcons.calendar,
                    color: AppColors.aquaDeep, size: 26),
                const SizedBox(width: 10),
                Text(en ? 'Exam countdown' : 'परीक्षा countdown',
                    style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 8),
            if (left != null) ...[
              Text(
                left > 0
                    ? (en ? '$left days left' : '$left दिन बाकी')
                    : left == 0
                        ? (en ? 'Exam is TODAY 🔥' : 'परीक्षा आज है 🔥')
                        : (en ? 'Exam date has passed' : 'परीक्षा की तारीख़ निकल गई'),
                style: theme.textTheme.headlineMedium
                    ?.copyWith(color: AppColors.aquaDeep),
              ),
              Text(
                '${daily.examName} • ${dayKey(daily.examDate!)}',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () => _pickDate(context, ref),
                    child: Text(en ? 'Change date' : 'तारीख़ बदलो'),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () async {
                      await ref.read(dailyProvider.notifier).setExam(null, '');
                      await refreshDailySystems(ref);
                    },
                    child: Text(en ? 'Remove' : 'हटाओ'),
                  ),
                ],
              ),
            ] else ...[
              Text(
                en
                    ? 'Set your exam date — the countdown and milestone reminders start from here.'
                    : 'अपनी परीक्षा की तारीख़ डालो — countdown और milestone याद यहीं से शुरू होगी।',
                style: theme.textTheme.bodyMedium,
              ),
              if (suggested != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    en
                        ? 'Suggestion for your class: board exams usually come in February (${dayKey(suggested)}).'
                        : 'तुम्हारी class के हिसाब से सुझाव: board परीक्षा आम तौर पर फ़रवरी में आती है (${dayKey(suggested)})।',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 8),
              GradientButton(
                label: en ? 'Set exam date' : 'परीक्षा की तारीख़ डालो',
                icon: AppIcons.calendar,
                onPressed: () => _pickDate(context, ref),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------- Tasks (aaj / kal) ----------------

class _TaskSection extends ConsumerWidget {
  const _TaskSection(
      {required this.title,
      required this.tasks,
      required this.date,
      required this.en});
  final String title;
  final List<DailyTask> tasks;
  final DateTime date;
  final bool en;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(en ? 'New task' : 'नया काम'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: InputDecoration(
              hintText: en ? 'e.g. Maths chapter 4 revision' : 'जैसे: गणित अध्याय 4 दोहराना'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(en ? 'Cancel' : 'रद्द')),
          FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(en ? 'Add' : 'जोड़ो')),
        ],
      ),
    );
    if (ok == true && ctrl.text.trim().isNotEmpty) {
      await ref.read(dailyProvider.notifier).addTask(ctrl.text, date);
      await refreshDailySystems(ref);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(title, style: theme.textTheme.titleMedium)),
                IconButton(
                  icon: const Icon(AppIcons.add, color: AppColors.aquaDeep),
                  onPressed: () => _add(context, ref),
                  tooltip: en ? 'Add task' : 'काम जोड़ो',
                ),
              ],
            ),
            if (tasks.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                    en ? 'Nothing here yet — add your own task.' : 'अभी कुछ नहीं — अपना काम जोड़ो।',
                    style: theme.textTheme.bodySmall),
              ),
            for (final t in tasks)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: t.done,
                onChanged: (_) async {
                  await ref.read(dailyProvider.notifier).toggleTask(t.id);
                  await refreshDailySystems(ref);
                },
                title: Text(t.title,
                    style: TextStyle(
                        decoration:
                            t.done ? TextDecoration.lineThrough : null)),
                secondary: IconButton(
                  icon: const Icon(AppIcons.close,
                      size: 18, color: AppColors.error),
                  onPressed: () =>
                      ref.read(dailyProvider.notifier).deleteTask(t.id),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Routine ----------------

class _RoutineSection extends ConsumerWidget {
  const _RoutineSection({required this.daily, required this.en});
  final DailyState daily;
  final bool en;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController();
    var time = const TimeOfDay(hour: 6, minute: 0);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(en ? 'Add to routine' : 'Routine में जोड़ो'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                autofocus: true,
                decoration: InputDecoration(
                    hintText: en ? 'e.g. Morning revision' : 'जैसे: सुबह का दोहराव'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () async {
                  final picked =
                      await showTimePicker(context: ctx, initialTime: time);
                  if (picked != null) setLocal(() => time = picked);
                },
                child: Text('${en ? 'Time' : 'समय'}: ${time.format(ctx)}'),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(en ? 'Cancel' : 'रद्द')),
            FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(en ? 'Add' : 'जोड़ो')),
          ],
        ),
      ),
    );
    if (ok == true && ctrl.text.trim().isNotEmpty) {
      final hh = time.hour.toString().padLeft(2, '0');
      final mm = time.minute.toString().padLeft(2, '0');
      await ref.read(dailyProvider.notifier).addRoutine('$hh:$mm', ctrl.text);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(en ? 'My daily routine' : 'मेरी रोज़ की routine',
                        style: theme.textTheme.titleMedium)),
                IconButton(
                  icon: const Icon(AppIcons.add, color: AppColors.aquaDeep),
                  onPressed: () => _add(context, ref),
                  tooltip: en ? 'Add' : 'जोड़ो',
                ),
              ],
            ),
            if (daily.routine.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                    en
                        ? 'Your own daily rhythm — add what you do every day.'
                        : 'तुम्हारी अपनी रोज़ की लय — जो रोज़ करते हो, जोड़ो।',
                    style: theme.textTheme.bodySmall),
              ),
            for (final r in daily.routine)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.heroTint,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(r.time,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.aquaDeep)),
                ),
                title: Text(r.title),
                trailing: IconButton(
                  icon: const Icon(AppIcons.close,
                      size: 18, color: AppColors.error),
                  onPressed: () =>
                      ref.read(dailyProvider.notifier).deleteRoutine(r.id),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Notification settings ----------------

class _NotifSection extends ConsumerWidget {
  const _NotifSection({required this.daily, required this.en});
  final DailyState daily;
  final bool en;

  Future<void> _pickTime(BuildContext context, WidgetRef ref,
      {required bool morning}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: morning
          ? TimeOfDay(hour: daily.morningH, minute: daily.morningM)
          : TimeOfDay(hour: daily.eveningH, minute: daily.eveningM),
    );
    if (picked != null) {
      if (morning) {
        await ref
            .read(dailyProvider.notifier)
            .setNotifFlags(morningH: picked.hour, morningM: picked.minute);
      } else {
        await ref
            .read(dailyProvider.notifier)
            .setNotifFlags(eveningH: picked.hour, eveningM: picked.minute);
      }
      await refreshDailySystems(ref);
    }
  }

  String _fmt(int h, int m) =>
      '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final n = ref.read(dailyProvider.notifier);
    Future<void> after(Future<void> f) async {
      await f;
      await refreshDailySystems(ref);
    }

    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('🔔', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 8),
                Text(en ? 'Reminders (in this phone)' : 'याद दिलाना (इसी फ़ोन में)',
                    style: theme.textTheme.titleMedium),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: daily.notifOn,
              onChanged: (v) => after(n.setNotifFlags(on: v)),
              title: Text(en ? 'All reminders' : 'सभी याद'),
            ),
            if (daily.notifOn) ...[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: daily.morningOn,
                onChanged: (v) => after(n.setNotifFlags(morning: v)),
                title: Text(en ? "Morning — Today's Step" : 'सुबह — आज का कदम'),
                subtitle: Text(_fmt(daily.morningH, daily.morningM)),
                secondary: IconButton(
                  icon: const Icon(AppIcons.time, color: AppColors.aquaDeep),
                  onPressed: () => _pickTime(context, ref, morning: true),
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: daily.eveningOn,
                onChanged: (v) => after(n.setNotifFlags(evening: v)),
                title: Text(en
                    ? 'Evening — only if work is left'
                    : 'शाम — सिर्फ़ काम बाकी हो तो'),
                subtitle: Text(_fmt(daily.eveningH, daily.eveningM)),
                secondary: IconButton(
                  icon: const Icon(AppIcons.time, color: AppColors.aquaDeep),
                  onPressed: () => _pickTime(context, ref, morning: false),
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: daily.examAlertsOn,
                onChanged: (v) => after(n.setNotifFlags(exam: v)),
                title: Text(en
                    ? 'Exam alerts — 30/15/7/1 days before'
                    : 'परीक्षा चेतावनी — 30/15/7/1 दिन पहले'),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: daily.weeklyOn,
                onChanged: (v) => after(n.setNotifFlags(weekly: v)),
                title: Text(en
                    ? 'Weekly — Field of the Week (Monday)'
                    : 'हफ़्ते में एक बार — Field of the Week (सोमवार)'),
              ),
            ],
            Text(
              en
                  ? 'No internet needed — reminders are set inside your phone. Time and on/off are fully yours.'
                  : 'इंटरनेट की ज़रूरत नहीं — याद तुम्हारे फ़ोन के अंदर ही तय होती है। समय और on/off पूरी तरह तुम्हारे हाथ में।',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
