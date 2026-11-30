import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/node.dart';
import '../../core/data/node_text.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/node_widgets.dart';
import '../../core/widgets/water_card.dart';
import 'sphere_view.dart';

/// Raaste tab — stack ke sabse upar wala node dikhata hai.
/// Choice = card drill-down, Course(jiske kadam hain) = timeline,
/// baaki leaf = vistaar. Zoom-map bilkul nahi (v4 ka faisla).
class TreeScreen extends ConsumerWidget {
  const TreeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final graphAsync = ref.watch(graphProvider);
    final stack = ref.watch(treeNavProvider);

    return PopScope(
      canPop: stack.length <= 1,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) ref.read(treeNavProvider.notifier).pop();
      },
      child: WaterScaffold(
        appBar: AppBar(title: Text(ref.watch(stringsProvider).tabPaths)),
        body: graphAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
                child: Text(ref.watch(stringsProvider).en
                    ? 'Could not load: $e'
                    : 'जानकारी लोड नहीं हुई: $e')),
          data: (graph) {
            final topId = stack.last;
            final node = graph.node(topId);
            if (node == null) {
              return Center(
                child: Text(ref.watch(stringsProvider).en
                    ? 'Path not found'
                    : 'रास्ता नहीं मिला'));
            }
            return Column(
              children: [
                _Breadcrumb(stack: stack, graph: graph),
                Expanded(
                  child: node.type == NodeType.choice
                      ? _ChoiceView(node: node)
                      : graph.isPathNode(node)
                          ? _PathView(node: node)
                          : _DetailView(node: node),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Breadcrumb extends ConsumerWidget {
  final List<String> stack;
  final dynamic graph;
  const _Breadcrumb({required this.stack, required this.graph});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final en = ref.watch(stringsProvider).en;
    if (stack.length <= 1) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < stack.length; i++) ...[
              if (i > 0)
                const Icon(Icons.chevron_right, size: 16, color: AppColors.dim),
              ActionChip(
                label: Text(
                  i == 0
                      ? (en ? 'Start' : 'शुरुआत')
                      : nodeName(graph.node(stack[i]), en, fallback: stack[i]),
                  style: TextStyle(
                    fontWeight:
                        i == stack.length - 1 ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
                onPressed: () =>
                    ref.read(treeNavProvider.notifier).popTo(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------- Choice (drill-down cards) ----------------

class _ChoiceView extends ConsumerStatefulWidget {
  final RoadmapNode node;
  const _ChoiceView({required this.node});

  @override
  ConsumerState<_ChoiceView> createState() => _ChoiceViewState();
}

class _ChoiceViewState extends ConsumerState<_ChoiceView> {
  bool _showAll = false;
  bool _sphere = true; // Naya default: ghumta hua gola; toggle se grid.

  @override
  void didUpdateWidget(covariant _ChoiceView old) {
    super.didUpdateWidget(old);
    if (old.node.id != widget.node.id) _showAll = false;
  }

  void _openNode(RoadmapNode node) {
    if (node.type == NodeType.career) {
      context.push('/career/${node.id}');
    } else {
      ref.read(treeNavProvider.notifier).push(node.id);
    }
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NodeIconBadge(node: widget.node, size: 54),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nodeName(widget.node, ref.watch(stringsProvider).en),
                    style: Theme.of(context).textTheme.headlineMedium),
                if (nodeOneLine(widget.node, ref.watch(stringsProvider).en) !=
                    null)
                  Text(
                      nodeOneLine(widget.node,
                          ref.watch(stringsProvider).en)!,
                      style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _ViewToggle(
            sphere: _sphere,
            onToggle: () => setState(() => _sphere = !_sphere),
          ),
        ],
      ),
    );
  }

  List<Widget> _altDoorTiles(List<RoadmapNode> altDoors) {
    return [
      const SizedBox(height: 12),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
            ref.watch(stringsProvider).en
                ? 'Changed your mind?'
                : 'अगर मन बदले तो?',
            style: Theme.of(context).textTheme.titleMedium),
      ),
      for (final alt in altDoors)
        WaterCard(
          child: ListTile(
            minTileHeight: 56,
            leading: NodeIconBadge(node: alt, size: 42),
            title: Text(nodeName(alt, ref.watch(stringsProvider).en)),
            subtitle: nodeOneLine(alt, ref.watch(stringsProvider).en) != null
                ? Text(nodeOneLine(alt, ref.watch(stringsProvider).en)!)
                : null,
            trailing: const Icon(AppIcons.forward),
            onTap: () => ref.read(treeNavProvider.notifier).push(alt.id),
          ),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final graph = ref.watch(graphProvider).value!;
    final kids = graph.visibleChildrenOf(widget.node.id);
    final visible = _showAll ? kids : kids.take(8).toList();
    final altDoors = graph.visibleAltDoorsOf(widget.node.id);

    if (_sphere) {
      return Column(
        children: [
          _header(context),
          Expanded(
            child: SphereView(
              key: ValueKey(widget.node.id),
              en: ref.watch(stringsProvider).en,
              headline: widget.node.id == 'root'
                  ? (ref.watch(stringsProvider).en
                      ? 'Choose your path'
                      : 'अपना रास्ता चुनो')
                  : nodeName(widget.node, ref.watch(stringsProvider).en),
              children: kids,
              onTapNode: _openNode,
            ),
          ),
          if (altDoors.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 168),
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 12),
                children: _altDoorTiles(altDoors),
              ),
            ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _header(context),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            // Responsive: phone par 2 column, badi screen par 3+.
            maxCrossAxisExtent: 200,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            childAspectRatio: 0.92,
          ),
          itemCount: visible.length,
          itemBuilder: (context, i) => _NodeCard(node: visible[i]),
        ),
        if (!_showAll && kids.length > 8)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: OutlinedButton(
              onPressed: () => setState(() => _showAll = true),
              child: Text('और देखो (${kids.length - 8} और)'),
            ),
          ),
        if (altDoors.isNotEmpty) ..._altDoorTiles(altDoors),
      ],
    );
  }
}

/// Gola ⇄ grid toggle — reference wale 2×2 grid button ki bhaavna.
/// Gola mode me chaar chaukor (grid par jaane ka sanket), grid mode me
/// gola (sphere) ka icon.
class _ViewToggle extends StatelessWidget {
  final bool sphere;
  final VoidCallback onToggle;
  const _ViewToggle({required this.sphere, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    return IconButton(
      tooltip: sphere ? 'ग्रिड में देखो' : 'गोले में देखो',
      onPressed: onToggle,
      icon: sphere
          ? SizedBox(
              width: 21,
              height: 21,
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 3,
                crossAxisSpacing: 3,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (var i = 0; i < 4; i++)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                ],
              ),
            )
          : Icon(Icons.public, color: color),
    );
  }
}

class _NodeCard extends ConsumerWidget {
  final RoadmapNode node;
  const _NodeCard({required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final en = ref.watch(stringsProvider).en;
    return WaterCard(
      margin: const EdgeInsets.all(2),
      onTap: () {
        if (node.type == NodeType.career) {
          context.push('/career/${node.id}');
        } else {
          ref.read(treeNavProvider.notifier).push(node.id);
        }
      },
      child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 4),
              NodeIconBadge(node: node, size: 62),
              const SizedBox(height: 10),
              Text(nodeName(node, en),
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              if (!en && node.nameEn != null)
                Text(node.nameEn!,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: AppColors.dim),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              const Spacer(),
              if (node.isBuilding)
                Text(en ? 'Path being built' : 'रास्ता बन रहा है',
                    style: TextStyle(
                        color: paletteOf(context).warningText,
                        fontWeight: FontWeight.w700,
                        fontSize: 13))
              else if (nodeDuration(node, en) != null)
                Text(nodeDuration(node, en)!,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
        ),
    );
  }
}

// ---------------- Path (kadam-dar-kadam timeline) ----------------

class _PathView extends ConsumerWidget {
  final RoadmapNode node;
  const _PathView({required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final graph = ref.watch(graphProvider).value!;
    final theme = Theme.of(context);
    final steps = graph.stepsOf(node.id);
    final career = graph.careerOf(node.id);
    final plans = ref.watch(plansProvider);
    final isPlanA = plans.planA?.courseId == node.id;
    final isPlanB = plans.planB?.courseId == node.id;
    final altDoors = graph.visibleAltDoorsOf(node.id);
    final en = ref.watch(stringsProvider).en;

    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NodeIconBadge(node: node, size: 64),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nodeName(node, en),
                        style: theme.textTheme.headlineMedium),
                    if (nodeOneLine(node, en) != null)
                      Text(nodeOneLine(node, en)!,
                          style: theme.textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (node.isBuilding)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: BuildingBanner(en: en),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: NodeBadges(node: node, en: en),
        ),
        if (nodeDesc(node, en) != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Text(nodeDesc(node, en)!, style: theme.textTheme.bodyLarge),
          ),
        if (nodeHostelNote(node, en) != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Text('${en ? 'Stay' : 'रहना'}: ${nodeHostelNote(node, en)!}',
                style: theme.textTheme.bodyMedium),
          ),
        const Divider(height: 24),
        for (var i = 0; i < steps.length; i++)
          _StepTile(index: i + 1, step: steps[i]),
        if (career != null)
          _CareerTile(career: career, courseId: node.id, en: en),
        const SizedBox(height: 12),
        if (career != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isPlanA)
                  Chip(
                      avatar: const Icon(AppIcons.check, size: 18),
                      label:
                          Text(en ? 'This is your Plan A' : 'यह तुम्हारा Plan A है'))
                else
                  GradientButton(
                    label: en ? 'Make this Plan A' : 'इसे Plan A बनाओ',
                    onPressed: () => ref
                        .read(plansProvider.notifier)
                        .savePlan('A', career.id, node.id),
                  ),
                const SizedBox(height: 8),
                if (isPlanB)
                  Chip(
                      avatar: const Icon(AppIcons.check, size: 18),
                      label:
                          Text(en ? 'This is your Plan B' : 'यह तुम्हारा Plan B है'))
                else
                  OutlinedButton(
                    onPressed: () => ref
                        .read(plansProvider.notifier)
                        .savePlan('B', career.id, node.id),
                    child: Text(en ? 'Keep as Plan B' : 'Plan B में रखो'),
                  ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  icon: const Icon(AppIcons.family),
                  label: Text(en ? 'Explain to family' : 'घर वालों को समझाओ'),
                  onPressed: () => context
                      .push('/samjhao/${career.id}?from=${node.id}'),
                ),
              ],
            ),
          ),
        if (altDoors.isNotEmpty) ...[
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
            ref.watch(stringsProvider).en
                ? 'Changed your mind?'
                : 'अगर मन बदले तो?',
                style: theme.textTheme.titleMedium),
          ),
          for (final alt in altDoors)
            WaterCard(
              child: ListTile(
                minTileHeight: 56,
                leading: NodeIconBadge(node: alt, size: 42),
                title: Text(nodeName(alt, en)),
                subtitle:
                    nodeOneLine(alt, en) != null ? Text(nodeOneLine(alt, en)!) : null,
                onTap: () =>
                    ref.read(treeNavProvider.notifier).push(alt.id),
              ),
            ),
        ],
        const SizedBox(height: 8),
        SourceFooter(node: node, en: en),
      ],
    );
  }
}

class _StepTile extends ConsumerWidget {
  final int index;
  final RoadmapNode step;
  const _StepTile({required this.index, required this.step});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final en = ref.watch(stringsProvider).en;
    final done = ref.watch(plansProvider).doneSteps.contains(step.id);
    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: done
                  ? paletteOf(context).success
                  : theme.colorScheme.primary,
              foregroundColor: Colors.white,
              child: done
                  ? const Icon(AppIcons.check, size: 20)
                  : Text('$index',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nodeName(step, en),
                      style: theme.textTheme.titleMedium),
                  if (nodeOneLine(step, en) != null)
                    Text(nodeOneLine(step, en)!),
                  if (nodeEligibility(step, en) != null)
                    Text('${en ? 'Eligibility' : 'योग्यता'}: ${nodeEligibility(step, en)}',
                        style: theme.textTheme.bodySmall),
                  if (nodeDuration(step, en) != null)
                    Text('${en ? 'Time' : 'समय'}: ${nodeDuration(step, en)}',
                        style: theme.textTheme.bodySmall),
                  if (nodeExamNote(step, en) != null)
                    Text(nodeExamNote(step, en)!,
                        style: theme.textTheme.bodySmall),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      style: TextButton.styleFrom(
                          minimumSize: const Size(48, 48)),
                      onPressed: () =>
                          ref.read(plansProvider.notifier).toggleStep(step.id),
                      child: Text(done
                          ? (en ? 'Done ✓ (tap to undo)' : 'हो गया ✓ (बदलो)')
                          : (en ? 'Mark done' : 'हो गया — टिक करो')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CareerTile extends StatelessWidget {
  final RoadmapNode career;
  final String courseId;
  final bool en;
  const _CareerTile(
      {required this.career, required this.courseId, this.en = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WaterCard(
      color: paletteOf(context).heroTint,
      child: ListTile(
        minTileHeight: 72,
        leading: NodeIconBadge(node: career, size: 48),
        title: Text(nodeName(career, en),
            style: theme.textTheme.titleMedium),
        subtitle: Text(nodeOneLine(career, en) ??
            (en ? 'First job / work' : 'पहली नौकरी / काम')),
        trailing: const Icon(AppIcons.forward),
        onTap: () => context.push('/career/${career.id}?from=$courseId'),
      ),
    );
  }
}

// ---------------- Leaf detail ----------------

class _DetailView extends ConsumerWidget {
  final RoadmapNode node;
  const _DetailView({required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final en = ref.watch(stringsProvider).en;
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NodeIconBadge(node: node, size: 58),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nodeName(node, en),
                        style: theme.textTheme.headlineMedium),
                    if (!en && node.nameEn != null)
                      Text(node.nameEn!, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (node.isBuilding)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: BuildingBanner(en: en),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: NodeBadges(node: node, en: en),
        ),
        if (nodeDesc(node, en) != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(nodeDesc(node, en)!, style: theme.textTheme.bodyLarge),
          ),
        if (nodeEligibility(node, en) != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Text('${en ? 'Eligibility' : 'योग्यता'}: ${nodeEligibility(node, en)}',
                style: theme.textTheme.bodyLarge),
          ),
        if (nodeHostelNote(node, en) != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Text('${en ? 'Stay' : 'रहना'}: ${nodeHostelNote(node, en)!}',
                style: theme.textTheme.bodyLarge),
          ),
        SourceFooter(node: node, en: en),
      ],
    );
  }
}
