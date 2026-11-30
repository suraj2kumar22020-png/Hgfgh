import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/catalog.dart';
import '../data/extras.dart';
import '../data/node_text.dart';
import '../extras_providers.dart';
import '../providers.dart';
import '../theme/app_theme.dart';
import 'water_card.dart';

/// Safalta-kahani card — asal kahani ho to woh (naam ke saath),
/// na ho to roadmap data se bana "aam rasta" (tathya hi, kahani nahi).
class SuccessStoryCard extends ConsumerWidget {
  final CatalogField field;
  const SuccessStoryCard({super.key, required this.field});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final stories = ref.watch(successStoriesProvider).value ?? const {};
    final story = stories[field.id];
    if (story != null) {
      return WaterCard(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.successStoryTitle, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(story.person,
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              Text(story.title(en), style: theme.textTheme.bodySmall),
              const SizedBox(height: 8),
              Text(story.story(en), style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      );
    }
    // Aam rasta — sirf data ke tathya: pehla kadam, mukhya course, manzil.
    final graph = ref.watch(graphProvider).value;
    if (graph == null || field.pathId == null) return const SizedBox.shrink();
    final steps = graph.stepsOf(field.pathId!);
    final career = graph.careerOf(field.pathId!);
    if (steps.isEmpty || career == null) return const SizedBox.shrink();
    final first = nodeName(steps.first, en);
    final course = steps.where((x) => x.type.name == 'course').firstOrNull;
    final courseName = course != null ? nodeName(course, en) : null;
    final careerName = nodeName(career, en);
    final t2j = nodeTimeToJob(career, en);
    final text = en
        ? 'Most people reach $careerName step by step: start with $first'
            '${courseName != null ? ', complete $courseName' : ''}, '
            'and keep clearing each step of this roadmap.'
            '${t2j != null ? ' Time to the first job: $t2j.' : ''}'
        : 'अधिकांश लोग $careerName तक कदम-दर-कदम पहुँचते हैं: शुरुआत $first से'
            '${courseName != null ? ', $courseName पूरा करो' : ''}, '
            'और इस roadmap का हर कदम पार करते जाओ।'
            '${t2j != null ? ' पहली नौकरी तक का समय: $t2j।' : ''}';
    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.successPathTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(text, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

/// ScholarshipScheme hissa — field se sambandhit asal yojanaen + aam yojanaen.
class ScholarshipsCard extends ConsumerWidget {
  final CatalogField field;
  const ScholarshipsCard({super.key, required this.field});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final all = ref.watch(scholarshipsProvider).value ?? const [];
    if (all.isEmpty) return const SizedBox.shrink();
    final list = scholarshipsFor(all, field);
    if (list.isEmpty) return const SizedBox.shrink();
    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.scholarshipsTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(s.scholarshipsSub, style: theme.textTheme.bodySmall),
            const SizedBox(height: 10),
            for (final sc in list) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(Icons.school_rounded,
                        size: 18, color: AppColors.ink),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(sc.name,
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w700)),
                            ),
                            if (sc.general)
                              Chip(
                                label: Text(s.generalScheme,
                                    style: theme.textTheme.labelSmall),
                                visualDensity: VisualDensity.compact,
                              ),
                          ],
                        ),
                        Text(sc.who(en), style: theme.textTheme.bodySmall),
                        Text(sc.provider(en),
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: AppColors.ink)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
