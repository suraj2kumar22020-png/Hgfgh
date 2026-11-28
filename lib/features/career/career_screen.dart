import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/node.dart';
import '../../core/data/node_text.dart';
import '../../core/providers.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/node_widgets.dart';
import '../../core/widgets/water_card.dart';

/// Career page (v4 screen 9): tabs — जानकारी / काम और नौकरी / सवाल।
/// Salary ka koi pakka number kabhi nahi (v4 ka niyam).
class CareerScreen extends ConsumerWidget {
  final String careerId;
  final String? fromCourseId;
  const CareerScreen({super.key, required this.careerId, this.fromCourseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final graphAsync = ref.watch(graphProvider);
    return graphAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(
          body: Center(
              child: Text(ref.watch(stringsProvider).en
                  ? 'Could not load: $e'
                  : 'लोड नहीं हुआ: $e'))),
      data: (graph) {
        final career = graph.node(careerId);
        if (career == null) {
          return Scaffold(
              body: Center(
                  child: Text(ref.watch(stringsProvider).en
                      ? 'Career not found'
                      : 'Career नहीं मिला')));
        }
        // from na mila ho to woh course khojo jiska antim padav yahi career hai
        String? courseId = fromCourseId;
        if (courseId == null) {
          for (final n in graph.all) {
            if (graph.careerOf(n.id)?.id == careerId) {
              courseId = n.id;
              break;
            }
          }
        }
        final course = courseId != null ? graph.node(courseId) : null;
        final plans = ref.watch(plansProvider);

        return DefaultTabController(
          length: 3,
          child: WaterScaffold(
            appBar: AppBar(
              title: Row(
                children: [
                  NodeIconBadge(node: career, size: 36),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                        nodeName(career, ref.watch(stringsProvider).en,
                            fallback: 'Career'),
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              bottom: TabBar(
                tabs: [
                  Tab(
                      text: ref.watch(stringsProvider).en
                          ? 'About'
                          : 'जानकारी'),
                  Tab(
                      text: ref.watch(stringsProvider).en
                          ? 'Work & Jobs'
                          : 'काम और नौकरी'),
                  Tab(
                      text:
                          ref.watch(stringsProvider).en ? 'Questions' : 'सवाल'),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: TabBarView(
                    children: [
                      _InfoTab(
                          career: career,
                          course: course,
                          en: ref.watch(stringsProvider).en),
                      _JobsTab(
                          career: career,
                          course: course,
                          en: ref.watch(stringsProvider).en),
                      _FaqTab(
                          career: career,
                          en: ref.watch(stringsProvider).en),
                    ],
                  ),
                ),
                if (course != null)
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (plans.planA?.courseId == course.id)
                            Chip(
                                avatar: const Icon(Icons.check, size: 18),
                                label: Text(ref.watch(stringsProvider).en
                                    ? 'This is your Plan A'
                                    : 'यह तुम्हारा Plan A है'))
                          else
                            GradientButton(
                              label: ref.watch(stringsProvider).en
                                  ? 'Make this Plan A'
                                  : 'इसे Plan A बनाओ',
                              onPressed: () => ref
                                  .read(plansProvider.notifier)
                                  .savePlan('A', career.id, course.id),
                            ),
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.groups_rounded),
                            label: Text(ref.watch(stringsProvider).en
                                ? 'Explain to family'
                                : 'घर वालों को समझाओ'),
                            onPressed: () => context.push(
                                '/samjhao/${career.id}?from=${course.id}'),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        ...children,
      ],
    );
  }
}

class _Para extends StatelessWidget {
  final String text;
  const _Para(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}

class _InfoTab extends StatelessWidget {
  final RoadmapNode career;
  final RoadmapNode? course;
  final bool en;
  const _InfoTab({required this.career, required this.course, this.en = false});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        if (nodeOneLine(career, en) != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(nodeOneLine(career, en)!,
                style: Theme.of(context).textTheme.titleLarge),
          ),
        if (nodeDesc(career, en) != null) _Para(nodeDesc(career, en)!),
        if (nodeADay(career, en) != null)
          _Section(
              title: en ? 'A day in this work' : 'एक दिन का काम',
              children: [_Para(nodeADay(career, en)!)]),
        if (course != null)
          _Section(title: en ? 'About this path' : 'रास्ते की जानकारी', children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: NodeBadges(node: course!, en: en),
            ),
            if (nodeTimeToJob(course!, en) != null)
              _Para(
                  '${en ? 'Time to first job' : 'पहली नौकरी तक'}: ${nodeTimeToJob(course!, en)}'),
            if (course!.cityMove != null)
              _Para('${en ? 'City' : 'शहर'}: ${course!.cityMove}'),
            if (nodeHostelNote(course!, en) != null)
              _Para('${en ? 'Stay' : 'रहना'}: ${nodeHostelNote(course!, en)}'),
            if (course!.difficulty != null)
              _Para(
                  '${en ? 'Difficulty' : 'मुश्किल स्तर'}: ${course!.difficulty}/5${nodeDifficultyReason(course!, en) != null ? ' — ${nodeDifficultyReason(course!, en)}' : ''}'),
          ]),
        const SizedBox(height: 8),
        SourceFooter(node: career, en: en),
      ],
    );
  }
}

class _JobsTab extends StatelessWidget {
  final RoadmapNode career;
  final RoadmapNode? course;
  final bool en;
  const _JobsTab({required this.career, required this.course, this.en = false});

  @override
  Widget build(BuildContext context) {
    final jobs = nodeJobs(career, en);
    final growth = nodeGrowth(career, en);
    final hasJobs = jobs.isNotEmpty;
    final hasGrowth = growth.isNotEmpty;
    if (!hasJobs && !hasGrowth) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
              en
                  ? 'Details of this work are being checked — coming soon.'
                  : 'इस काम की जानकारी जाँचकर जल्द आएगी।',
              textAlign: TextAlign.center),
        ),
      );
    }
    return ListView(
      children: [
        if (hasJobs)
          _Section(title: en ? 'Jobs you can get' : 'मिलने वाले काम', children: [
            for (final j in jobs)
              ListTile(
                minTileHeight: 52,
                leading: const Icon(Icons.work_rounded),
                title: Text(j),
              ),
          ]),
        if (hasGrowth)
          _Section(title: en ? 'How you grow' : 'आगे बढ़ने का रास्ता', children: [
            for (final g in growth) _Para('• $g'),
          ]),
        if (nodeTimeToJob(career, en) != null)
          _Section(
              title: en ? 'Time' : 'समय',
              children: [
                _Para(
                    '${en ? 'Time to first job' : 'पहली नौकरी तक'}: ${nodeTimeToJob(career, en)}')
              ]),
      ],
    );
  }
}

class _FaqTab extends StatelessWidget {
  final RoadmapNode career;
  final bool en;
  const _FaqTab({required this.career, this.en = false});

  @override
  Widget build(BuildContext context) {
    final faqs = [...career.faqStudent, ...career.faqFamily];
    if (faqs.isEmpty && nodeMyths(career, en).isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
              en
                  ? 'Answers to common questions are being checked — coming soon.'
                  : 'आम सवालों के जवाब जाँचकर जल्द आएँगे।',
              textAlign: TextAlign.center),
        ),
      );
    }
    return ListView(
      children: [
        for (final f in faqs)
          if (f is Map)
            ExpansionTile(
              title: Text(f['q_hi']?.toString() ?? ''),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(f['a_hi']?.toString() ?? ''),
                  ),
                ),
              ],
            ),
        if (nodeMyths(career, en).isNotEmpty)
          _Section(title: en ? 'Myths' : 'झूठी बातें', children: [
            for (final m in nodeMyths(career, en)) _Para('✗ $m'),
          ]),
      ],
    );
  }
}
