import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/node.dart';
import '../../core/data/node_text.dart';
import '../../core/i18n/strings.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/water_card.dart';

/// Roadmap screen — **Flowing Light Path** layout (user ka chuna hua),
/// Liquid Water Glass rang-roop me:
/// sabse upar us field ki ASAL photo aur manzil (goal),
/// kadam neeche ki ore ultate kram me — sabse pehla kadam sabse neeche,
/// taaki nazar neeche (shuruaat) se upar (manzil) tak behti lahar ki
/// tarah chale. Beech me behti hui aqua rekha aur boondein (node gole).
/// Neeche "Yeh Mera Goal Hai" select; goal Home par dikhta hai,
/// hatana bhi yahin se hota hai.
class RoadmapScreen extends ConsumerWidget {
  final String fieldId;
  const RoadmapScreen({super.key, required this.fieldId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final p = paletteOf(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final catalogAsync = ref.watch(catalogProvider);
    final graphAsync = ref.watch(graphProvider);
    final goalId = ref.watch(goalProvider);

    return WaterScaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(AppIcons.back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Roadmap'),
      ),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (catalog) {
          final field = catalog.byId(fieldId);
          if (field == null) {
            return Center(child: Text(s.noResults));
          }
          if (!field.ready) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FieldIconBadge(field: field, size: 64),
                    const SizedBox(height: 14),
                    Text(field.name(en),
                        style: theme.textTheme.titleLarge,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    Text(s.roadmapBuildingMsg,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            );
          }
          return graphAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (graph) {
              final path = graph.node(field.pathId!);
              if (path == null) {
                return Center(child: Text(s.roadmapBuildingMsg));
              }
              final steps = graph.stepsOf(path.id);
              final career = graph.careerOf(path.id);
              final isGoal = goalId == field.id;
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  // ---------- Sabse upar: asal photo + manzil ----------
                  SizedBox(
                    height: 230,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          field.photoAsset,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.aquaLight,
                                  AppColors.aquaDeep
                                ],
                              ),
                            ),
                            child: const Icon(AppIcons.goal,
                                size: 64, color: Colors.white54),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                AppColors.aquaDeep.withOpacity(0.82),
                              ],
                              stops: const [0.35, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          right: 18,
                          bottom: 14,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.22),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                                child: Text(
                                  s.goalWord,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.2),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                field.name(en),
                                style: theme.textTheme.headlineMedium
                                    ?.copyWith(color: Colors.white),
                              ),
                              if (field.oneLine(en) != null)
                                Text(
                                  field.oneLine(en)!,
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(
                                          color: Colors.white
                                              .withOpacity(0.92)),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // ---------- Goal select / hatana ----------
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 2),
                    child: isGoal
                        ? WaterCard(
                            margin: EdgeInsets.zero,
                            color: p.heroTint,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              child: Row(
                                children: [
                                  const Icon(AppIcons.goal,
                                      color: AppColors.aquaDeep),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(s.goalSet,
                                        style:
                                            theme.textTheme.titleMedium),
                                  ),
                                  TextButton(
                                    onPressed: () => ref
                                        .read(goalProvider.notifier)
                                        .clearGoal(),
                                    child: Text(s.removeGoal),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : GradientButton(
                            label: s.setGoal,
                            icon: AppIcons.goal,
                            onPressed: () => ref
                                .read(goalProvider.notifier)
                                .setGoal(field.id),
                          ),
                  ),
                  if (nodeDesc(path, en) != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Text(nodeDesc(path, en)!,
                          style: theme.textTheme.bodyLarge),
                    ),
                  // ---------- Flowing path: kadam (ulta kram) ----------
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      children: [
                        for (var i = steps.length - 1; i >= 0; i--)
                          _StepRow(
                            step: steps[i],
                            number: i + 1,
                            en: en,
                            isFirst: i == 0,
                            isLast: i == steps.length - 1,
                          ),
                        // Shuruaat ka nishan — sabse neeche
                        Padding(
                          padding:
                              const EdgeInsets.fromLTRB(16, 2, 16, 6),
                          child: Row(
                            children: [
                              Container(
                                width: 46,
                                alignment: Alignment.center,
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    border: Border.all(
                                        color: AppColors.aqua, width: 2),
                                  ),
                                  child: const Icon(AppIcons.drop,
                                      size: 18, color: AppColors.aqua),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(s.startHere,
                                  style: theme.textTheme.titleMedium
                                      ?.copyWith(
                                          color: AppColors.aquaDeep)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // ---------- Career ki gehri jankari ----------
                  if (career != null)
                    _CareerDetails(career: career, pathId: path.id, en: en, s: s),
                  const SizedBox(height: 26),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Ek kadam — behti rekha par gola (boond jaisa), bagal me glass card.
/// Card par tick = kadam pura (progress save hoti hai).
class _StepRow extends ConsumerWidget {
  final RoadmapNode step;
  final int number;
  final bool en;
  final bool isFirst;
  final bool isLast;
  const _StepRow({
    required this.step,
    required this.number,
    required this.en,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final plans = ref.watch(plansProvider);
    final done = plans.doneSteps.contains(step.id);
    final duration = nodeDuration(step, en);
    final eligibility = nodeEligibility(step, en);
    final examNote = nodeExamNote(step, en);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Behti rekha + gola
            SizedBox(
              width: 46,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: 4,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: isLast
                              ? [AppColors.aquaLight, AppColors.aqua]
                              : [AppColors.aqua.withOpacity(0.35), AppColors.aquaLight],
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.aquaLight, AppColors.aqua],
                      ),
                      border: Border.all(color: Colors.white, width: 2.4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.aqua.withOpacity(0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: done
                          ? const Icon(AppIcons.check,
                              color: Colors.white, size: 20)
                          : Text(
                              '$number',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16),
                            ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: 4,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: isFirst
                              ? [AppColors.aqua.withOpacity(0.0), AppColors.aqua.withOpacity(0.0)]
                              : [AppColors.aquaLight, AppColors.aqua.withOpacity(0.35)],
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Kadam card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: WaterCard(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                nodeName(step, en),
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            Checkbox(
                              value: done,
                              onChanged: (_) => ref
                                  .read(plansProvider.notifier)
                                  .toggleStep(step.id),
                            ),
                          ],
                        ),
                        if (duration != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Row(
                              children: [
                                const Icon(AppIcons.time,
                                    size: 16, color: AppColors.aquaDeep),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                      '${s.duration}: $duration',
                                      style: theme.textTheme.bodySmall),
                                ),
                              ],
                            ),
                          ),
                        if (nodeOneLine(step, en) != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(nodeOneLine(step, en)!,
                                style: theme.textTheme.bodyMedium),
                          ),
                        if (eligibility != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(AppIcons.factCheck,
                                    size: 16, color: AppColors.aquaDeep),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                      '${s.eligibility}: $eligibility',
                                      style: theme.textTheme.bodySmall),
                                ),
                              ],
                            ),
                          ),
                        if (examNote != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(AppIcons.exam,
                                    size: 16, color: AppColors.aquaDeep),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text('${s.exam}: $examNote',
                                      style: theme.textTheme.bodySmall),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Career node ki gehri jankari — naukri, ek din, badhat, samay.
class _CareerDetails extends StatelessWidget {
  final RoadmapNode career;
  final String pathId;
  final bool en;
  final S s;
  const _CareerDetails(
      {required this.career, required this.pathId, required this.en, required this.s});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final jobs = nodeJobs(career, en);
    final aDay = nodeADay(career, en);
    final growth = nodeGrowth(career, en);
    final t2j = nodeTimeToJob(career, en);
    final desc = nodeDesc(career, en);
    if (jobs == null && aDay == null && growth == null && t2j == null && desc == null) {
      return const SizedBox.shrink();
    }
    return WaterCard(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(nodeName(career, en), style: theme.textTheme.titleLarge),
            if (desc != null) ...[
              const SizedBox(height: 6),
              Text(desc, style: theme.textTheme.bodyLarge),
            ],
            if (t2j != null) ...[
              const SizedBox(height: 10),
              _DetailLine(
                  icon: AppIcons.time, label: s.timeToJob, text: t2j),
            ],
            if (jobs != null && jobs.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(s.jobs, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              for (final j in jobs)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(AppIcons.check,
                          size: 17, color: AppColors.success),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(j, style: theme.textTheme.bodyMedium)),
                    ],
                  ),
                ),
            ],
            if (aDay != null) ...[
              const SizedBox(height: 10),
              Text(s.aDay, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(aDay, style: theme.textTheme.bodyLarge),
            ],
            if (growth != null && growth.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(s.growth, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              for (final g in growth)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(AppIcons.chart,
                          size: 17, color: AppColors.aquaDeep),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(g, style: theme.textTheme.bodyMedium)),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 14),
            GradientButton(
              label: s.samjhao,
              icon: AppIcons.family,
              onPressed: () => context.push(
                  '/samjhao/${career.id}?from=$pathId'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final IconData icon;
  final String label;
  final String text;
  const _DetailLine(
      {required this.icon, required this.label, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.aquaDeep),
        const SizedBox(width: 6),
        Expanded(
          child: Text('$label: $text', style: theme.textTheme.bodyLarge),
        ),
      ],
    );
  }
}
