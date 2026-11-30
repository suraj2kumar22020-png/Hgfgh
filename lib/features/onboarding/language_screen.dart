import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/strings.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// Pehli screen — bhasha chunna (user ka pakka order):
/// jo bhasha yahan chuni, poora app usi me rahega;
/// baad me Profile/Me tab se badal sakte hain.
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final p = paletteOf(context);
    return WaterScaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, view) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: view.maxHeight),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 118,
                        height: 118,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.rim, width: 2),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.softShadow,
                              blurRadius: 28,
                              offset: Offset(0, 14),
                            ),
                            BoxShadow(
                              color: AppColors.softShadow2,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/liquid_drop.webp',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'रास्ता • Raasta',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'हर field का कदम-दर-कदम रास्ता\nEvery field, step by step',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: p.dim),
                    ),
                    const SizedBox(height: 36),
                    Text(
                      'अपनी भाषा चुनो • Choose your language',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    _LangButton(
                      title: 'हिन्दी',
                      subtitle: 'पूरा app हिन्दी में',
                      onTap: () => ref
                          .read(languageProvider.notifier)
                          .setLang(AppLang.hi),
                    ),
                    const SizedBox(height: 14),
                    _LangButton(
                      title: 'English',
                      subtitle: 'Whole app in English',
                      onTap: () => ref
                          .read(languageProvider.notifier)
                          .setLang(AppLang.en),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LangButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _LangButton(
      {required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WaterCard(
      margin: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            const Icon(AppIcons.language, color: AppColors.ink),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleLarge),
                  Text(subtitle, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(AppIcons.forward, color: AppColors.ink),
          ],
        ),
      ),
    );
  }
}
