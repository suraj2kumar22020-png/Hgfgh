import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/obsidian_card.dart';
import '../../core/widgets/theme_toggle.dart';

/// Ghar (v4 screen 5): namaskar + Mera Raasta card + deadline card +
/// Hafte ka Field + 5 jad-darwaze. Pehle screen par ek hi bada kaam.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profiles = ref.watch(profilesProvider);
    final graphAsync = ref.watch(graphProvider);
    final seedAsync = ref.watch(seedDataProvider);
    final active = profiles.active;

    if (!profiles.loaded || active == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final plans = ref.watch(plansProvider);
    final doors = graphAsync.value?.rootDoors ?? const [];
    final graph = graphAsync.value;
    final planACourse =
        plans.planA != null && graph != null ? graph.node(plans.planA!.courseId) : null;
    final planACareer =
        plans.planA != null && graph != null ? graph.node(plans.planA!.careerId) : null;
    final kadam = graph != null ? aajKaKadam(graph, plans) : null;

    // Deadline card: bundle ke exam_calendar se (V1 = card, calendar V2).
    final calendar = seedAsync.value?.examCalendar ?? const [];
    final nextExam = calendar.isEmpty ? null : calendar.first as Map;

    // Hafte ka Field (52 kahaniyan — content pipeline se bharega).
    final fields = seedAsync.value?.fieldOfWeek ?? const [];

    return ObsidianScaffold(
      appBar: AppBar(
        title: const Text('रास्ता'),
        actions: [
          const ThemeToggle(),
          const SizedBox(width: 4),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => context.push('/profile'),
              child: CircleAvatar(
                backgroundColor: Color(active.colorValue),
                child: Text(
                  active.name.isNotEmpty ? active.name[0] : '?',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text.rich(
              TextSpan(
                style: theme.textTheme.headlineMedium,
                children: [
                  const TextSpan(text: 'नमस्ते, '),
                  TextSpan(
                    text: active.name,
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                ],
              ),
            ),
          ),
          if (stageLabel(active.stageId) != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text('तुम अभी: ${stageLabel(active.stageId)}',
                  style: theme.textTheme.bodyMedium),
            ),

          // ---- Mera Raasta card ----
          ObsidianCard(
            color: paletteOf(context).heroTint,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(AppIcons.myPath),
                      const SizedBox(width: 8),
                      Text('मेरा रास्ता', style: theme.textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (planACareer != null) ...[
                    Text(planACareer.nameHi ?? '',
                        style: theme.textTheme.titleLarge),
                    if (planACourse != null)
                      Text('रास्ता: ${planACourse.nameHi ?? ''}'),
                    if (kadam != null) ...[
                      const SizedBox(height: 8),
                      Text('आज का कदम: $kadam',
                          style: theme.textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                    const SizedBox(height: 8),
                    GradientButton(
                      label: 'मेरा रास्ता देखो',
                      onPressed: () =>
                          StatefulNavigationShell.of(context).goBranch(2),
                    ),
                  ] else ...[
                    const Text('अभी कोई रास्ता नहीं चुना।'),
                    const SizedBox(height: 8),
                    GradientButton(
                      label: 'रास्ता चुनो',
                      onPressed: () =>
                          StatefulNavigationShell.of(context).goBranch(1),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // ---- Deadline card (bundle data se; khaali ho to nahi dikhega) ----
          if (nextExam != null)
            ObsidianCard(
              child: ListTile(
                minTileHeight: 64,
                leading: Icon(AppIcons.calendar,
                    color: paletteOf(context).warningText),
                title: Text(
                    '${nextExam['exam_id'] ?? 'Exam'} — आख़िरी तारीख़ पास है'),
                subtitle: const Text('पूरी जानकारी रास्ते के पेज पर देखो'),
              ),
            ),

          // ---- Hafte ka Field ----
          if (fields.isNotEmpty)
            ObsidianCard(
              child: ListTile(
                minTileHeight: 64,
                leading: const Icon(AppIcons.career),
                title: const Text('इस हफ़्ते का Field'),
                subtitle: Text(
                    ((fields.first as Map)['title_hi'] ?? '').toString()),
              ),
            ),

          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text('कहाँ से शुरू करोगे?',
                style: theme.textTheme.titleMedium),
          ),
          for (final door in doors)
            ObsidianCard(
              child: ListTile(
                minTileHeight: 72,
                leading: NodeIconBadge(node: door, size: 50),
                title: Text(door.nameHi ?? '',
                    style: theme.textTheme.titleMedium),
                subtitle: door.oneLineHi != null ? Text(door.oneLineHi!) : null,
                trailing: const Icon(AppIcons.forward),
                onTap: () {
                  ref.read(treeNavProvider.notifier).openDoor(door.id);
                  StatefulNavigationShell.of(context).goBranch(1);
                },
              ),
            ),

          const SizedBox(height: 8),
          ObsidianCard(
            child: ListTile(
              minTileHeight: 64,
              leading: Icon(AppIcons.shield, color: theme.colorScheme.primary),
              title: const Text('पैसे माँगे तो रुको — ठगी से बचो'),
              subtitle: const Text('लाल झंडे और भरोसे की जानकारी'),
              trailing: const Icon(AppIcons.forward),
              onTap: () => context.push('/trust'),
            ),
          ),
        ],
      ),
    );
  }
}
