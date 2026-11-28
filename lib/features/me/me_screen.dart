import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/providers.dart';
import '../../core/widgets/obsidian_card.dart';

/// "Main" tab: profiles badlo/jodo, charan, bharosa, data version.
class MeScreen extends ConsumerWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(profilesProvider);
    final active = state.active;
    final seed = ref.watch(seedDataProvider).value;

    return ObsidianScaffold(
      appBar: AppBar(title: const Text('मैं')),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        children: [
          if (active != null)
            ObsidianCard(
              child: ListTile(
                minTileHeight: 72,
                leading: CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(active.colorValue),
                  child: Text(active.name.isNotEmpty ? active.name[0] : '?',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w700)),
                ),
                title: Text(active.name, style: theme.textTheme.titleMedium),
                subtitle:
                    Text(stageLabel(active.stageId) ?? 'चरण नहीं चुना'),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text('Profiles — एक phone, कई बच्चे',
                style: theme.textTheme.titleMedium),
          ),
          for (final p in state.profiles)
            ObsidianCard(
              child: ListTile(
                minTileHeight: 60,
                leading: CircleAvatar(backgroundColor: Color(p.colorValue)),
                title: Text(p.name),
                subtitle: Text(stageLabel(p.stageId) ?? ''),
                trailing: state.activeId == p.id
                    ? const Chip(label: Text('चालू'))
                    : const Text('बदलो'),
                onTap: () =>
                    ref.read(profilesProvider.notifier).switchActive(p.id),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.add_rounded),
              label: const Text('नया profile जोड़ो'),
              onPressed: () => context.push('/profile'),
            ),
          ),
          const Divider(height: 24),
          ObsidianCard(
            child: ListTile(
              minTileHeight: 60,
              leading: const Icon(Icons.stairs_rounded),
              title: const Text('मेरा चरण बदलो'),
              subtitle: Text(stageLabel(active?.stageId) ?? 'अभी नहीं चुना'),
              trailing: const Icon(Icons.arrow_forward_rounded),
              onTap: () => context.push('/start'),
            ),
          ),
          ObsidianCard(
            child: ListTile(
              minTileHeight: 60,
              leading: const Icon(Icons.verified_user_rounded),
              title: const Text('भरोसा और सुरक्षा'),
              subtitle: const Text('ठगी के लाल झंडे, जानकारी के स्रोत'),
              trailing: const Icon(Icons.arrow_forward_rounded),
              onTap: () => context.push('/trust'),
            ),
          ),
          ObsidianCard(
            child: ListTile(
              minTileHeight: 60,
              leading: const Icon(Icons.info_outline_rounded),
              title: const Text('इस app के बारे में'),
              subtitle: Text(
                  'Raasta (कार्यकारी नाम) · डेटा संस्करण ${seed?.dataVersion ?? '—'} · '
                  'पूरी तरह ऑफ़लाइन, कोई account नहीं'),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              'भाषा: हिंदी (English विकल्प आगे आएगा)। '
              'तुम्हारा सारा data सिर्फ इसी phone पर रहता है।',
            ),
          ),
        ],
      ),
    );
  }
}
