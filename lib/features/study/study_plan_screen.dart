import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/study_plan.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/extras_cards.dart';
import '../../core/widgets/water_card.dart';

/// Padhai Plan — ek field ka poora adhyayan vivaran:
/// kaun si kitabein (maanak chinh ke saath), har kadam par kya padhna hai,
/// roz kitni der, aur yaad rakhne ka tareeka.
class StudyPlanScreen extends ConsumerWidget {
  const StudyPlanScreen({super.key, required this.fieldId});
  final String fieldId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final theme = Theme.of(context);
    final catalogAsync = ref.watch(catalogProvider);
    final graphAsync = ref.watch(graphProvider);

    return WaterScaffold(
      appBar: AppBar(title: Text(en ? 'Padhai Plan' : 'पढ़ाई प्लान')),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (catalog) {
          final field = catalog.byId(fieldId);
          if (field == null) {
            return Center(child: Text(s.noResults));
          }
          return graphAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (graph) {
              final plan = buildStudyPlan(field: field, graph: graph);
              return ListView(
                padding: const EdgeInsets.only(top: 8, bottom: 28),
                children: [
                  // ---------- Header ----------
                  WaterCard(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              field.photoAsset,
                              width: 74,
                              height: 74,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 74,
                                height: 74,
                                color: AppColors.heroTint,
                                child: const Icon(AppIcons.book,
                                    color: AppColors.aquaDeep, size: 30),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(field.name(en),
                                    style: theme.textTheme.titleLarge),
                                Text(
                                  en
                                      ? 'What to study, how long daily, and which books — step by step.'
                                      : 'क्या पढ़ना है, रोज़ कितनी देर, और कौन सी किताबें — कदम-दर-कदम।',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // ---------- Maanak kitabein ----------
                  if (plan.coreBooks.isNotEmpty) ...[
                    _SectionTitle(
                        en ? 'Standard books for this field' : 'इस क्षेत्र की maanak kitabein'),
                    WaterCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final b in plan.coreBooks)
                              _BookRow(book: b, en: en),
                          ],
                        ),
                      ),
                    ),
                  ],
                  // ---------- Har kadam ki padhai ----------
                  _SectionTitle(en ? 'Study for every step' : 'हर कदम की पढ़ाई'),
                  for (var i = 0; i < plan.steps.length; i++)
                    WaterCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 30,
                                  height: 30,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        AppColors.aquaLight,
                                        AppColors.aqua
                                      ],
                                    ),
                                  ),
                                  child: Center(
                                    child: Text('${i + 1}',
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14)),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                      en
                                          ? plan.steps[i].stepNameEn
                                          : plan.steps[i].stepNameHi,
                                      style: theme.textTheme.titleMedium),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(AppIcons.time,
                                    size: 16, color: AppColors.aquaDeep),
                                const SizedBox(width: 5),
                                Text(en ? plan.steps[i].dailyEn : plan.steps[i].dailyHi,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                        color: AppColors.aquaDeep,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(en ? plan.steps[i].focusEn : plan.steps[i].focusHi,
                                style: theme.textTheme.bodyMedium),
                            if (plan.steps[i].books.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              for (final b in plan.steps[i].books)
                                _BookRow(book: b, en: en),
                            ],
                          ],
                        ),
                      ),
                    ),
                  // ---------- Scholarship ----------
                  ScholarshipsCard(field: field),
                  const SizedBox(height: 8),

                  // ---------- Yaad rakhne ka tareeka ----------
                  _SectionTitle(en ? 'How to remember' : 'याद रखने का तरीक़ा'),
                  WaterCard(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(en ? plan.tipEn : plan.tipHi,
                          style: theme.textTheme.bodyMedium),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 2),
      child: Text(text,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(color: AppColors.aquaDeep)),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({required this.book, required this.en});
  final BookRef book;
  final bool en;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(AppIcons.book, size: 19, color: AppColors.aquaDeep),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(book.name(en), style: theme.textTheme.bodyLarge),
                Text(en ? book.noteEn : book.noteHi,
                    style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: book.standard ? AppColors.heroTint : AppColors.warningBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              book.standard
                  ? (en ? 'Standard' : 'मानक')
                  : (en ? 'General advice' : 'आम सलाह'),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: book.standard
                    ? AppColors.aquaDeep
                    : AppColors.warningText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
