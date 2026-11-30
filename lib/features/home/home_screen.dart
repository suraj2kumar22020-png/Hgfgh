import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/daily_providers.dart';
import '../../core/data/catalog.dart';
import '../../core/providers.dart';
import '../../core/widget_update.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/water_card.dart';

/// Home — Liquid Water Glass:
/// namaskar, mera goal (chuna ho to), liquid glass search pill,
/// categories aur 250 field cards. Search me field likhte hi
/// us field ke naam wala card/button aata hai — ek click par
/// poora roadmap khulta hai (user ka pakka order).
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  String? _categoryEn;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(dailyProvider.notifier).recordVisit();
      await refreshDailySystems(ref);
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openField(CatalogField f) {
    final s = ref.read(stringsProvider);
    if (f.ready) {
      context.push('/roadmap/${f.id}');
    } else {
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(f.name(s.en)),
          content: Text(s.roadmapBuildingMsg),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(s.en ? 'OK' : 'ठीक है'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = paletteOf(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final profile = ref.watch(profilesProvider).active;
    final catalogAsync = ref.watch(catalogProvider);
    final goalId = ref.watch(goalProvider);

    return WaterScaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Header: CAREER tasveer + namaskar ---
            // User ka order: upar wale hisse me wahi CAREER wala image
            // (water-glass akshar + briefcase wala chadhta aadmi) jo
            // Welcome par hai; naam ke peeche dhundhli parat NAHI —
            // naam seedha tasveer par, gehra rang + halki safed
            // text-shadow ke saath taaki har akshar saaf padhe.
            SizedBox(
              height: 138,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/welcome_career.webp',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.05),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile != null
                                    ? s.hello(profile.name)
                                    : s.appName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.headlineMedium
                                    ?.copyWith(shadows: const [
                                  Shadow(
                                      color: Color(0x8CFFFFFF),
                                      blurRadius: 8,
                                      offset: Offset(0, 1)),
                                ]),
                              ),
                              Text(
                                s.tagline,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                    color: AppColors.ink.withOpacity(0.82),
                                    shadows: const [
                                      Shadow(
                                          color: Color(0x8CFFFFFF),
                                          blurRadius: 8,
                                          offset: Offset(0, 1)),
                                    ]),
                              ),
                            ],
                          ),
                        ),
                        if (profile != null)
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Color(profile.colorValue),
                            child: Text(
                              profile.name.isNotEmpty ? profile.name[0] : '?',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // --- Mera Goal card ---
            catalogAsync.when(
              data: (catalog) {
                final goal = goalId == null ? null : catalog.byId(goalId);
                if (goal == null) return const SizedBox.shrink();
                return WaterCard(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 2),
                  color: p.heroTint,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        const Icon(AppIcons.goal,
                            color: AppColors.ink, size: 30),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.myGoal,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                      color: AppColors.ink,
                                      fontWeight: FontWeight.w700)),
                              Text(goal.name(en),
                                  style: theme.textTheme.titleMedium),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () => _openField(goal),
                          child: Text(s.viewRoadmap),
                        ),
                        IconButton(
                          icon: const Icon(AppIcons.close, size: 20),
                          tooltip: s.removeGoal,
                          onPressed: () =>
                              ref.read(goalProvider.notifier).clearGoal(),
                        ),
                      ],
                    ),
                  ),
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            // --- Liquid search pill ---
            // CAREER header se ekadam sata hua (upar gap sirf 2) —
            // tight-crop wala patla band kam se kam jagah khata hai.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
              child: LiquidSearchBar(
                controller: _searchCtrl,
                hint: s.searchHint,
                onChanged: (v) => setState(() => _query = v),
                onSubmitted: (_) => FocusScope.of(context).unfocus(),
              ),
            ),
            // --- Body ---
            Expanded(
              child: catalogAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('$e')),
                data: (catalog) {
                  if (_query.trim().isNotEmpty) {
                    return _SearchResults(
                      results: catalog.search(_query),
                      en: en,
                      readyLabel: s.roadmapReady,
                      buildingLabel: s.roadmapBuilding,
                      noResults: s.noResults,
                      noResultsSub: s.noResultsSub,
                      onTap: _openField,
                    );
                  }
                  final shown = catalog.byCategory(_categoryEn);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ---------- Do fields ki tulna ----------
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                        child: WaterCard(
                          onTap: () => context.push('/compare'),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            child: Row(
                              children: [
                                const Icon(Icons.compare_arrows_rounded,
                                    color: AppColors.ink, size: 26),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(s.compareTitle,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium),
                                ),
                                const Icon(AppIcons.forward,
                                    color: AppColors.ink),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 46,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 5),
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(s.allCategory),
                                selected: _categoryEn == null,
                                onSelected: (_) =>
                                    setState(() => _categoryEn = null),
                              ),
                            ),
                            for (final c in catalog.categories)
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(c.name(en)),
                                  selected: _categoryEn == c.en,
                                  onSelected: (_) =>
                                      setState(() => _categoryEn = c.en),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            // Responsive: phone par 2 column, badi
                            // screen (600dp+) par khud 3+ column.
                            maxCrossAxisExtent: 210,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.98,
                          ),
                          itemCount: shown.length,
                          itemBuilder: (ctx, i) => _FieldCard(
                            field: shown[i],
                            en: en,
                            readyLabel: s.roadmapReady,
                            buildingLabel: s.roadmapBuilding,
                            onTap: () => _openField(shown[i]),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  final CatalogField field;
  final bool en;
  final String readyLabel;
  final String buildingLabel;
  final VoidCallback onTap;
  const _FieldCard({
    required this.field,
    required this.en,
    required this.readyLabel,
    required this.buildingLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WaterCard(
      margin: EdgeInsets.zero,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FieldIconBadge(field: field, size: 46),
            const SizedBox(height: 8),
            Text(
              field.name(en),
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontSize: 16, height: 1.3),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3),
            Expanded(
              child: Text(
                field.oneLine(en) ?? '',
                style: theme.textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            _ReadyChip(
                ready: field.ready,
                readyLabel: readyLabel,
                buildingLabel: buildingLabel),
          ],
        ),
      ),
    );
  }
}

class _ReadyChip extends StatelessWidget {
  final bool ready;
  final String readyLabel;
  final String buildingLabel;
  const _ReadyChip(
      {required this.ready,
      required this.readyLabel,
      required this.buildingLabel});

  @override
  Widget build(BuildContext context) {
    // Preview page ki .ready chip jaisi — gloss fill, grey rim,
    // slate text; ready/building ka antar sirf icon se.
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF4FAFC), Color(0xFFE6F0F4)],
        ),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.rim, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ready ? AppIcons.check : AppIcons.building,
              size: 13, color: AppColors.ink),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              ready ? readyLabel : buildingLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  final List<CatalogField> results;
  final bool en;
  final String readyLabel;
  final String buildingLabel;
  final String noResults;
  final String noResultsSub;
  final void Function(CatalogField) onTap;
  const _SearchResults({
    required this.results,
    required this.en,
    required this.readyLabel,
    required this.buildingLabel,
    required this.noResults,
    required this.noResultsSub,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(AppIcons.search, size: 44, color: AppColors.ink),
              const SizedBox(height: 12),
              Text(noResults, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(noResultsSub,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      );
    }
    // Search par field ke naam wale button — ek click = poora roadmap.
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      itemCount: results.length,
      itemBuilder: (ctx, i) {
        final f = results[i];
        return WaterCard(
          margin: const EdgeInsets.only(bottom: 10),
          onTap: () => onTap(f),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                FieldIconBadge(field: f, size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(f.name(en), style: theme.textTheme.titleMedium),
                      if (f.oneLine(en) != null)
                        Text(f.oneLine(en)!,
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                _ReadyChip(
                    ready: f.ready,
                    readyLabel: readyLabel,
                    buildingLabel: buildingLabel),
              ],
            ),
          ),
        );
      },
    );
  }
}
