import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/data/node_text.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// Mera Raasta (v4 screen 11): Plan A progress + Plan B + documents checklist.
class MyPathScreen extends ConsumerWidget {
  const MyPathScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final graph = ref.watch(graphProvider).value;
    final plans = ref.watch(plansProvider);

    if (graph == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    Widget planCard(String slot, PlanSlot? plan) {
      if (plan == null) {
        return WaterCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Plan $slot', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(ref.watch(stringsProvider).en
                    ? 'Empty right now. Open any path and make it a Plan.'
                    : 'अभी खाली है। किसी रास्ते को खोलकर Plan बनाओ।'),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () =>
                      StatefulNavigationShell.of(context).goBranch(1),
                  child: Text(
                      ref.watch(stringsProvider).en ? 'See paths' : 'रास्ते देखो'),
                ),
              ],
            ),
          ),
        );
      }
      final course = graph.node(plan.courseId);
      final career = graph.node(plan.careerId);
      final steps = course != null ? graph.stepsOf(course.id) : const [];
      final doneCount =
          steps.where((s) => plans.doneSteps.contains(s.id)).length;
      return WaterCard(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  'Plan $slot — ${nodeName(career, ref.watch(stringsProvider).en)}',
                  style: theme.textTheme.titleMedium),
              if (course != null)
                Text(
                    '${ref.watch(stringsProvider).en ? 'Path' : 'रास्ता'}: ${nodeName(course, ref.watch(stringsProvider).en)}'),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: steps.isEmpty ? 0 : doneCount / steps.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(6),
              ),
              const SizedBox(height: 6),
              Text(ref.watch(stringsProvider).en
                  ? '$doneCount / ${steps.length} steps done'
                  : '$doneCount / ${steps.length} कदम पूरे'),
              const SizedBox(height: 8),
              for (final s in steps)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: plans.doneSteps.contains(s.id),
                  onChanged: (_) =>
                      ref.read(plansProvider.notifier).toggleStep(s.id),
                  title: Text(
                      nodeName(s, ref.watch(stringsProvider).en)),
                  subtitle:
                      nodeDuration(s, ref.watch(stringsProvider).en) != null
                          ? Text(
                              '${ref.watch(stringsProvider).en ? 'Time' : 'समय'}: ${nodeDuration(s, ref.watch(stringsProvider).en)}')
                          : null,
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  style:
                      TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: () {
                    if (course != null) {
                      final chain = graph
                          .pathFromRoot(course.id)
                          .map((n) => n.id)
                          .toList();
                      ref.read(treeNavProvider.notifier).openPath(chain);
                    }
                    StatefulNavigationShell.of(context).goBranch(1);
                  },
                  child: Text(ref.watch(stringsProvider).en
                      ? 'See the full path'
                      : 'पूरा रास्ता देखो'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return WaterScaffold(
      appBar: AppBar(title: Text(ref.watch(stringsProvider).tabMyPath)),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        children: [
          const _GoalCard(),
          WaterCard(
            onTap: () => context.push('/progress'),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.emoji_events_rounded,
                      color: AppColors.aquaDeep, size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(ref.watch(stringsProvider).viewProgressCard,
                        style: theme.textTheme.titleMedium),
                  ),
                  const Icon(AppIcons.forward, color: AppColors.aqua),
                ],
              ),
            ),
          ),
          planCard('A', plans.planA),
          planCard('B', plans.planB),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(ref.watch(stringsProvider).en
                  ? 'Documents — keep these ready'
                  : 'Documents — तैयार रखो',
                style: theme.textTheme.titleMedium),
          ),
          WaterCard(
            child: Column(
              children: [
                for (final d in docDefs)
                  CheckboxListTile(
                    value: plans.doneDocs.contains(d.id),
                    onChanged: (_) =>
                        ref.read(plansProvider.notifier).toggleDoc(d.id),
                    title: Text(d.labelHi),
                    secondary: const Icon(AppIcons.doc),
                  ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              'रास्ता बदलना गलती नहीं है — बहुत से बच्चे बदलते हैं। '
              'पुरानी प्रगति इसी profile में रहती है।',
            ),
          ),
        ],
      ),
    );
  }
}


/// Mera Goal — roadmap par goal chun-te hi yahan aa jata hai.
/// Khol/band (expand/collapse) karke kadam yahin se tick hote hain.
class _GoalCard extends ConsumerStatefulWidget {
  const _GoalCard();

  @override
  ConsumerState<_GoalCard> createState() => _GoalCardState();
}

class _GoalCardState extends ConsumerState<_GoalCard> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final goalId = ref.watch(goalProvider);
    final catalog = ref.watch(catalogProvider).value;
    final graph = ref.watch(graphProvider).value;
    if (goalId == null || catalog == null || graph == null) {
      return const SizedBox.shrink();
    }
    final field = catalog.byId(goalId);
    if (field == null || field.pathId == null) return const SizedBox.shrink();
    final steps = graph.stepsOf(field.pathId!);
    final plans = ref.watch(plansProvider);
    final doneCount = steps.where((st) => plans.doneSteps.contains(st.id)).length;

    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Row(
                children: [
                  const Icon(AppIcons.goal, color: AppColors.aquaDeep),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                        '${en ? 'My Goal' : 'मेरा Goal'} — ${field.name(en)}',
                        style: theme.textTheme.titleMedium),
                  ),
                  Icon(_expanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded),
                ],
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: steps.isEmpty ? 0 : doneCount / steps.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(6),
            ),
            const SizedBox(height: 6),
            Text(en
                ? '$doneCount / ${steps.length} steps done'
                : '$doneCount / ${steps.length} कदम पूरे'),
            if (_expanded) ...[
              const SizedBox(height: 6),
              for (final st in steps)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: plans.doneSteps.contains(st.id),
                  onChanged: (_) =>
                      ref.read(plansProvider.notifier).toggleStep(st.id),
                  title: Text(nodeName(st, en)),
                  subtitle: nodeDuration(st, en) != null
                      ? Text('${en ? 'Time' : 'समय'}: ${nodeDuration(st, en)}')
                      : null,
                ),
              Row(
                children: [
                  TextButton(
                    onPressed: () => context.push('/roadmap/${field.id}'),
                    child: Text(en ? 'Open roadmap' : 'Roadmap खोलो'),
                  ),
                  TextButton(
                    onPressed: () => context.push('/padhai/${field.id}'),
                    child: Text(en ? 'Padhai Plan' : 'पढ़ाई प्लान'),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () =>
                        ref.read(goalProvider.notifier).clearGoal(),
                    child: Text(en ? 'Remove goal' : 'Goal हटाओ'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
