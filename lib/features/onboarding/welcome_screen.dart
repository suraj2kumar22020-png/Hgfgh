import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/profile.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// Welcome screen — user ki bheji "Welcome Back" 3D tasveer wala layout,
/// par Liquid Water Glass style me aur background me water-CAREER wali
/// tasveer. Fields sirf naam + class hain — koi email/password nahi,
/// koi account nahi (offline app).
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final _nameCtrl = TextEditingController();
  String? _stageId;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    final s = ref.read(stringsProvider);
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(s.nameRequired)));
      return;
    }
    final p = await ref
        .read(profilesProvider.notifier)
        .create(name, AppColors.aqua.value);
    if (_stageId != null) {
      await ref.read(profilesProvider.notifier).setStage(p.id, _stageId!);
    }
    // Aage router khud bhejega: profile bante hi redirect /welcome se
    // /home kar deta hai (alag se go() karne par Welcome neeche reh
    // jaati thi — dohari navigation ka nuksaan).
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = paletteOf(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;

    return WaterScaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Background tasveer — CAREER par chadhta aadmi, water style me.
            // AspectRatio: poori composition har screen par dikhe (cover-crop
            // phone par C aur R akshar kaat deta tha).
            AspectRatio(
              aspectRatio: 1280 / 670,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/welcome_career.webp',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          p.bgTop.withOpacity(0.0),
                          p.bgTop,
                        ],
                        stops: const [0.45, 0.75, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Text(
                s.welcome,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium
                    ?.copyWith(color: AppColors.aquaDeep),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                s.welcomeSub,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: p.dim),
              ),
            ),
            const SizedBox(height: 16),
            WaterCard(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(s.yourName, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameCtrl,
                      textCapitalization: TextCapitalization.words,
                      style: theme.textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: s.nameHint,
                        prefixIcon: const Icon(Icons.person_rounded,
                            color: AppColors.aquaDeep),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(s.yourClass, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final st in stageOptions)
                          ChoiceChip(
                            label: Text(st.label(en)),
                            selected: _stageId == st.id,
                            onSelected: (_) =>
                                setState(() => _stageId = st.id),
                          ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    GradientButton(
                      label: s.start,
                      icon: AppIcons.forward,
                      onPressed: _start,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
