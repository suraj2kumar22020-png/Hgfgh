import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

import 'daily_providers.dart';
import 'data/daily.dart';
import 'notifications.dart';
import 'providers.dart';

/// Phone ki home-screen widget + notifications ko vartamaan haalat se
/// taaza rakho — Aaj ka Kadam aur exam countdown.
/// Har call surakshit (try/catch): widget/plugin na ho to app rukta nahi.
Future<void> refreshDailySystems(WidgetRef ref) async {
  try {
    final daily = ref.read(dailyProvider);
    final en = ref.read(stringsProvider).en;
    final plans = ref.read(plansProvider);

    String? goalName;
    String? nextStep;
    final catalog = await ref.read(catalogProvider.future);
    final goalId = ref.read(goalProvider);
    if (goalId != null) {
      goalName = catalog.byId(goalId)?.name(en);
    }
    final graph = await ref.read(graphProvider.future);
    nextStep = aajKaKadam(graph, plans, en: en);
    if (nextStep == null && goalId != null) {
      final field = catalog.byId(goalId);
      if (field?.pathId != null) {
        for (final s in graph.stepsOf(field!.pathId!)) {
          if (!plans.doneSteps.contains(s.id)) {
            nextStep = en ? (s.nameEn ?? s.nameHi) : (s.nameHi ?? s.nameEn);
            break;
          }
        }
      }
    }

    final profile = ref.read(profilesProvider).active;
    final isBoard = profile?.stageId == 'stage.9_10' ||
        profile?.stageId == 'stage.11_12';

    final readyIds = [
      for (final f in catalog.fields)
        if (f.ready) f.id
    ];
    final fotwId = fieldOfTheWeek(readyIds, DateTime.now());
    final fotwName = fotwId != null ? catalog.byId(fotwId)?.name(en) : null;

    await NotificationsService.refreshAll(
      daily,
      en: en,
      goalName: goalName,
      nextStep: nextStep,
      isBoardStage: isBoard,
      weeklyFieldName: fotwName,
    );

    // --- Home-screen widget ---
    try {
      final kadam = nextStep ??
          (en ? 'Open Raasta — see your next step' : 'Raasta खोलो — अपना अगला कदम देखो');
      var countdown = '';
      if (daily.examDate != null) {
        final left = daysToExam(daily.examDate!, DateTime.now());
        if (left >= 0) {
          final name =
              daily.examName.isNotEmpty ? daily.examName : (en ? 'Exam' : 'परीक्षा');
          countdown = en ? '$name: $left days left' : '$name: $left दिन बाकी';
        }
      }
      await HomeWidget.saveWidgetData<String>(
          'widget_title', en ? "💧 Today's Step" : '💧 आज का कदम');
      await HomeWidget.saveWidgetData<String>('aaj_ka_kadam', kadam);
      await HomeWidget.saveWidgetData<String>('exam_countdown', countdown);
      await HomeWidget.updateWidget(androidName: 'HomeScreenWidgetProvider');
    } catch (_) {}
  } catch (_) {}
}
