import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// "Tum abhi kahan ho?" — profile ke baad ka dusra kadam (v4 §4.1 + delta).
/// 6 bade options; ek tap, koi form nahi. "Baad me" bhi hai.
class StageScreen extends ConsumerStatefulWidget {
  const StageScreen({super.key});

  @override
  ConsumerState<StageScreen> createState() => _StageScreenState();
}

class _StageScreenState extends ConsumerState<StageScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final active = ref.watch(profilesProvider).active;
    final s = ref.watch(stringsProvider);
    final en = s.en;

    return WaterScaffold(
      appBar: AppBar(title: Text(s.whereAreYou)),
      body: ListView(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              en
                  ? '${active?.name ?? ''}, where are you in your studies right now? '
                      'Your paths will start from the right place.'
                  : '${active?.name ?? ''}, तुम अभी पढ़ाई में कहाँ हो? '
                      'इससे तुम्हारे रास्ते सही जगह से शुरू होंगे।',
              style: theme.textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 8),
          for (final s in stageOptions)
            WaterCard(
              color: _selected == s.id ? paletteOf(context).selectedTint : null,
              child: ListTile(
                minTileHeight: 64,
                leading: Icon(
                  _selected == s.id
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: theme.colorScheme.primary,
                ),
                title: Text(s.label(en), style: theme.textTheme.titleMedium),
                onTap: () => setState(() => _selected = s.id),
              ),
            ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GradientButton(
              label: en ? 'Continue' : 'आगे बढ़ो',
              onPressed: _selected == null || active == null
                  ? null
                  : () async {
                      await ref
                          .read(profilesProvider.notifier)
                          .setStage(active.id, _selected!);
                      if (!context.mounted) return;
                      context.go('/home');
                    },
            ),
          ),
          TextButton(
            onPressed: () => context.go('/home'),
            child: Text(en ? 'I will tell later' : 'बाद में बताऊँगा'),
          ),
        ],
      ),
    );
  }
}
