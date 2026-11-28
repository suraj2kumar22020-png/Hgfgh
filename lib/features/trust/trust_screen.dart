import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/obsidian_card.dart';

/// Bharosa page (v4 §9): laal jhande + "jaankari kahan se aati hai".
class TrustScreen extends ConsumerWidget {
  const TrustScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final seed = ref.watch(seedDataProvider).value;
    final frauds = seed?.fraudPatterns ?? const [];

    return ObsidianScaffold(
      appBar: AppBar(title: const Text('भरोसा और सुरक्षा')),
      body: ListView(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        children: [
          ObsidianCard(
            color: paletteOf(context).warningBg,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(AppIcons.alert,
                      color: paletteOf(context).warningText, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'किसी भी रास्ते पर कोई पैसे माँगे — "सीट पक्की", "नौकरी पक्की", '
                      '"बिना exam दाख़िला" — तो पहले रुको। यह ठगी हो सकती है।',
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(color: paletteOf(context).warningText),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text('लाल झंडे — ठगी की पहचान',
                style: theme.textTheme.titleMedium),
          ),
          for (final f in frauds)
            ObsidianCard(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(((f as Map)['title_hi'] ?? '').toString(),
                        style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(((f)['warning_hi'] ?? '').toString()),
                    const SizedBox(height: 4),
                    Text(((f)['safe_step_hi'] ?? '').toString(),
                        style: TextStyle(
                            color: paletteOf(context).success,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text('जानकारी कहाँ से आती है?',
                style: theme.textTheme.titleMedium),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              'हर रास्ते की जानकारी सरकारी और आधिकारिक स्रोतों से ली जाती है '
              'और जाँचकर ही app में डाली जाती है। हर पेज के नीचे स्रोत और '
              'जाँच की तारीख़ लिखी होती है। जो जानकारी जाँची नहीं गई, वह app '
              'में दिखती ही नहीं।\n\n'
              'यह app पूरी तरह मुफ़्त है। कोई account नहीं, कोई विज्ञापन नहीं, '
              'और तुम्हारी जानकारी phone से बाहर नहीं जाती।',
            ),
          ),
        ],
      ),
    );
  }
}
