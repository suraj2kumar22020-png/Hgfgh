/// Mahine ki pragati ka hisaab — shudh function (test-yogya).
/// Kadam poore hone ki taarikh StepProgress.doneAt se aati hai.
class MonthlyProgress {
  final int stepsThisMonth;
  final List<String> stepIdsThisMonth;
  final int goalDone;
  final int goalTotal;

  const MonthlyProgress({
    required this.stepsThisMonth,
    required this.stepIdsThisMonth,
    required this.goalDone,
    required this.goalTotal,
  });

  double get goalFraction =>
      goalTotal == 0 ? 0 : goalDone / goalTotal;
}

MonthlyProgress computeMonthly({
  required Map<String, int?> doneAtByNode,
  required DateTime now,
  required List<String> goalStepIds,
  required Set<String> doneSteps,
}) {
  final monthStart = DateTime(now.year, now.month).millisecondsSinceEpoch;
  final nextMonth = DateTime(now.year, now.month + 1).millisecondsSinceEpoch;
  final thisMonth = <String>[];
  doneAtByNode.forEach((nodeId, doneAt) {
    if (doneAt != null && doneAt >= monthStart && doneAt < nextMonth) {
      thisMonth.add(nodeId);
    }
  });
  final goalDone = goalStepIds.where(doneSteps.contains).length;
  return MonthlyProgress(
    stepsThisMonth: thisMonth.length,
    stepIdsThisMonth: thisMonth,
    goalDone: goalDone,
    goalTotal: goalStepIds.length,
  );
}
