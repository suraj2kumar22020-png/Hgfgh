import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/node.dart';
import '../../core/providers.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/node_widgets.dart';
import '../../core/widgets/obsidian_card.dart';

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
      error: (e, _) => Scaffold(body: Center(child: Text('लोड नहीं हुआ: $e'))),
      data: (graph) {
        final career = graph.node(careerId);
        if (career == null) {
          return const Scaffold(body: Center(child: Text('Career नहीं मिला')));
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
          child: ObsidianScaffold(
            appBar: AppBar(
              title: Row(
                children: [
                  NodeIconBadge(node: career, size: 36),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(career.nameHi ?? 'Career',
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'जानकारी'),
                  Tab(text: 'काम और नौकरी'),
                  Tab(text: 'सवाल'),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: TabBarView(
                    children: [
                      _InfoTab(career: career, course: course),
                      _JobsTab(career: career, course: course),
                      _FaqTab(career: career),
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
                            const Chip(
                                avatar: Icon(Icons.check, size: 18),
                                label: Text('यह तुम्हारा Plan A है'))
                          else
                            GradientButton(
                              label: 'इसे Plan A बनाओ',
                              onPressed: () => ref
                                  .read(plansProvider.notifier)
                                  .savePlan('A', career.id, course.id),
                            ),
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.groups_rounded),
                            label: const Text('घर वालों को समझाओ'),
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
  const _InfoTab({required this.career, required this.course});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        if (career.oneLineHi != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(career.oneLineHi!,
                style: Theme.of(context).textTheme.titleLarge),
          ),
        if (career.descHi != null) _Para(career.descHi!),
        if (career.aDayHi != null)
          _Section(title: 'एक दिन का काम', children: [_Para(career.aDayHi!)]),
        if (course != null)
          _Section(title: 'रास्ते की जानकारी', children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: NodeBadges(node: course!),
            ),
            if (course!.timeToJob != null)
              _Para('पहली नौकरी तक: ${course!.timeToJob}'),
            if (course!.cityMove != null) _Para('शहर: ${course!.cityMove}'),
            if (course!.hostelNoteHi != null)
              _Para('रहना: ${course!.hostelNoteHi}'),
            if (course!.difficulty != null)
              _Para(
                  'मुश्किल स्तर: ${course!.difficulty}/5${course!.difficultyReasonHi != null ? ' — ${course!.difficultyReasonHi}' : ''}'),
          ]),
        const SizedBox(height: 8),
        SourceFooter(node: career),
      ],
    );
  }
}

class _JobsTab extends StatelessWidget {
  final RoadmapNode career;
  final RoadmapNode? course;
  const _JobsTab({required this.career, required this.course});

  @override
  Widget build(BuildContext context) {
    final hasJobs = career.jobsHi != null && career.jobsHi!.isNotEmpty;
    final hasGrowth = career.growthHi != null && career.growthHi!.isNotEmpty;
    if (!hasJobs && !hasGrowth) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('इस काम की जानकारी जाँचकर जल्द आएगी।',
              textAlign: TextAlign.center),
        ),
      );
    }
    return ListView(
      children: [
        if (hasJobs)
          _Section(title: 'मिलने वाले काम', children: [
            for (final j in career.jobsHi!)
              ListTile(
                minTileHeight: 52,
                leading: const Icon(Icons.work_rounded),
                title: Text(j),
              ),
          ]),
        if (hasGrowth)
          _Section(title: 'आगे बढ़ने का रास्ता', children: [
            for (final g in career.growthHi!) _Para('• $g'),
          ]),
        if (career.timeToJob != null)
          _Section(title: 'समय', children: [_Para('पहली नौकरी तक: ${career.timeToJob}')]),
      ],
    );
  }
}

class _FaqTab extends StatelessWidget {
  final RoadmapNode career;
  const _FaqTab({required this.career});

  @override
  Widget build(BuildContext context) {
    final faqs = [...career.faqStudent, ...career.faqFamily];
    if (faqs.isEmpty && career.mythsHi.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('आम सवालों के जवाब जाँचकर जल्द आएँगे।',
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
        if (career.mythsHi.isNotEmpty)
          _Section(title: 'झूठी बातें', children: [
            for (final m in career.mythsHi) _Para('✗ $m'),
          ]),
      ],
    );
  }
}
