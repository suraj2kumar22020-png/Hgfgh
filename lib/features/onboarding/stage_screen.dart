import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/providers.dart';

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

    return Scaffold(
      appBar: AppBar(title: const Text('तुम कहाँ हो?')),
      body: ListView(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '${active?.name ?? ''}, तुम अभी पढ़ाई में कहाँ हो? '
              'इससे तुम्हारे रास्ते सही जगह से शुरू होंगे।',
              style: theme.textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 8),
          for (final s in stageOptions)
            Card(
              color: _selected == s.id
                  ? theme.colorScheme.primaryContainer
                  : null,
              child: ListTile(
                minTileHeight: 64,
                leading: Icon(
                  _selected == s.id
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: theme.colorScheme.primary,
                ),
                title: Text(s.labelHi, style: theme.textTheme.titleMedium),
                onTap: () => setState(() => _selected = s.id),
              ),
            ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FilledButton(
              onPressed: _selected == null || active == null
                  ? null
                  : () async {
                      await ref
                          .read(profilesProvider.notifier)
                          .setStage(active.id, _selected!);
                      if (!context.mounted) return;
                      context.go('/home');
                    },
              child: const Text('आगे बढ़ो'),
            ),
          ),
          TextButton(
            onPressed: () => context.go('/home'),
            child: const Text('बाद में बताऊँगा'),
          ),
        ],
      ),
    );
  }
}
