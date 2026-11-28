import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/extras.dart';
import 'data/progress.dart';
import 'providers.dart';

final scholarshipsProvider =
    FutureProvider<List<ScholarshipScheme>>((ref) => loadScholarships());

final successStoriesProvider =
    FutureProvider<Map<String, SuccessStory>>((ref) => loadSuccessStories());

/// Is mahine ki pragati — StepProgress.doneAt + goal ke kadam.
final monthlyProgressProvider = FutureProvider<MonthlyProgress>((ref) async {
  final db = ref.watch(databaseProvider);
  final profileId = ref.watch(profilesProvider).active?.id ?? '';
  final rows = await (db.select(db.stepProgress)
        ..where((t) => t.profileId.equals(profileId)))
      .get();
  final doneMap = {
    for (final r in rows)
      if (r.done) r.nodeId: r.doneAt
  };
  final plans = ref.watch(plansProvider);
  var goalSteps = <String>[];
  final goalId = ref.watch(goalProvider);
  if (goalId != null) {
    final catalog = await ref.watch(catalogProvider.future);
    final graph = await ref.watch(graphProvider.future);
    final f = catalog.byId(goalId);
    if (f?.pathId != null) {
      goalSteps = graph.stepsOf(f!.pathId!).map((s) => s.id).toList();
    }
  }
  return computeMonthly(
    doneAtByNode: doneMap,
    now: DateTime.now(),
    goalStepIds: goalSteps,
    doneSteps: plans.doneSteps,
  );
});
