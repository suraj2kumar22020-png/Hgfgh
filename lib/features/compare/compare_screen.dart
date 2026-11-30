import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/catalog.dart';
import '../../core/data/compare.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// Do fields ki aamne-saamne tulna — kul samay, kharcha, kadam,
/// kathinai, naukri ki disha. Sab roadmap data se; ghada kuch nahi.
class CompareScreen extends ConsumerStatefulWidget {
  const CompareScreen({super.key});

  @override
  ConsumerState<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends ConsumerState<CompareScreen> {
  CatalogField? _a;
  CatalogField? _b;

  Future<void> _pick(bool first) async {
    final catalog = ref.read(catalogProvider).value;
    if (catalog == null) return;
    final s = ref.read(stringsProvider);
    final picked = await showModalBottomSheet<CatalogField>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _FieldPicker(
        fields: catalog.fields.where((f) => f.ready).toList(),
        en: s.en,
        title: first ? s.comparePickFirst : s.comparePickSecond,
      ),
    );
    if (picked == null) return;
    setState(() {
      if (first) {
        _a = picked;
      } else {
        _b = picked;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final graph = ref.watch(graphProvider).value;

    String costLabel(String? band) => switch (band) {
          'low' => s.costLow,
          'medium' => s.costMedium,
          'high' => s.costHigh,
          _ => '—',
        };

    Widget side(CatalogField? f, bool first) {
      return Expanded(
        child: WaterCard(
          onTap: () => _pick(first),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Icon(first ? Icons.looks_one_rounded : Icons.looks_two_rounded,
                    color: AppColors.ink),
                const SizedBox(height: 6),
                Text(
                  f != null
                      ? (en ? f.nameEn : f.nameHi)
                      : s.compareTapToPick,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleSmall,
                ),
                if (f != null)
                  Text(en ? f.categoryEn : f.categoryEn,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ),
      );
    }

    Widget row(String label, String va, String vb) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Text(va,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium)),
            SizedBox(
              width: 118,
              child: Text(label,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium
                      ?.copyWith(color: AppColors.ink)),
            ),
            Expanded(
                child: Text(vb,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium)),
          ],
        ),
      );
    }

    CompareInfo? ia, ib;
    if (graph != null && _a != null) ia = compareInfo(graph, _a!, en);
    if (graph != null && _b != null) ib = compareInfo(graph, _b!, en);

    return Scaffold(
      appBar: AppBar(title: Text(s.compareTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(children: [side(_a, true), const SizedBox(width: 12), side(_b, false)]),
          const SizedBox(height: 16),
          if (ia != null && ib != null)
            WaterCard(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    row(s.cmpMainCourse, ia.mainCourseTime ?? '—',
                        ib.mainCourseTime ?? '—'),
                    const Divider(),
                    row(s.cmpTimeToJob, ia.timeToJob ?? '—',
                        ib.timeToJob ?? '—'),
                    const Divider(),
                    row(s.cmpCost, costLabel(ia.costBand),
                        costLabel(ib.costBand)),
                    const Divider(),
                    row(s.cmpSteps, '${ia.stepsCount}', '${ib.stepsCount}'),
                    if (ia.difficulty != null || ib.difficulty != null) ...[
                      const Divider(),
                      row(
                          s.cmpDifficulty,
                          ia.difficulty != null ? '${ia.difficulty} / 5' : '—',
                          ib.difficulty != null ? '${ib.difficulty} / 5' : '—'),
                    ],
                    if (ia.difficultyReason != null ||
                        ib.difficultyReason != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: Text(ia.difficultyReason ?? '',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall)),
                          const SizedBox(width: 118),
                          Expanded(
                              child: Text(ib.difficultyReason ?? '',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall)),
                        ],
                      ),
                    ],
                    const Divider(),
                    row(s.cmpJobs, ia.jobs.join('\n'), ib.jobs.join('\n')),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FieldPicker extends StatefulWidget {
  final List<CatalogField> fields;
  final bool en;
  final String title;
  const _FieldPicker(
      {required this.fields, required this.en, required this.title});

  @override
  State<_FieldPicker> createState() => _FieldPickerState();
}

class _FieldPickerState extends State<_FieldPicker> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final q = _q.trim().toLowerCase();
    final list = q.isEmpty
        ? widget.fields
        : widget.fields
            .where((f) =>
                f.nameEn.toLowerCase().contains(q) ||
                f.nameHi.contains(_q.trim()))
            .toList();
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      builder: (ctx, controller) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(widget.title,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                TextField(
                  autofocus: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search_rounded),
                    hintText: widget.en ? 'Search a field…' : 'Field खोजो…',
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (v) => setState(() => _q = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: controller,
              itemCount: list.length,
              itemBuilder: (ctx, i) {
                final f = list[i];
                return ListTile(
                  title: Text(widget.en ? f.nameEn : f.nameHi),
                  subtitle:
                      Text(widget.en ? f.categoryEn : f.categoryEn),
                  onTap: () => Navigator.of(context).pop(f),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
