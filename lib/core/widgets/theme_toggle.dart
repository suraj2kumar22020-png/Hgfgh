import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';
import '../theme/app_theme.dart';

/// Light/Dark toggle — user ke Pinterest pin wali shakal:
/// goli-aakar (pill) switch, andar aaram se sarakta hua gola knob,
/// ek taraf sooraj (light) aur dusri taraf chand (dark) ka chhota nishan,
/// dark mode me pill ke kinare baingani neon chamak (violet glow).
/// Home header me rehta hai; pasand DB me save hoti hai (themeModeProvider).
class ThemeToggle extends ConsumerWidget {
  const ThemeToggle({super.key});

  static const double _pillW = 64;
  static const double _pillH = 36;
  static const double _knob = 30;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final p = paletteOf(context);

    return Semantics(
      button: true,
      label: dark ? 'Light mode चालू करो' : 'Dark mode चालू करो',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => ref.read(themeModeProvider.notifier).toggle(),
        // Tap area kam se kam 44dp — pill uske beech me.
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 2),
          alignment: Alignment.center,
          child: Container(
            width: _pillW,
            height: _pillH,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: p.surfaceHigh,
              border: Border.all(
                color: dark
                    ? AppColors.violet.withOpacity(0.65)
                    : p.border,
                width: 1.2,
              ),
              boxShadow: [
                if (dark)
                  BoxShadow(
                    color: AppColors.violet.withOpacity(0.45),
                    blurRadius: 12,
                  )
                else
                  BoxShadow(
                    color: p.shadowDark,
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
            child: Stack(
              children: [
                // Sooraj ka nishan — bayein (light taraf).
                Positioned(
                  left: 8,
                  top: 0,
                  bottom: 0,
                  child: Icon(
                    Icons.wb_sunny_rounded,
                    size: 15,
                    color: dark ? p.dim : const Color(0xFFD97706),
                  ),
                ),
                // Chand ka nishan — dayein (dark taraf).
                Positioned(
                  right: 8,
                  top: 0,
                  bottom: 0,
                  child: Icon(
                    Icons.dark_mode_rounded,
                    size: 15,
                    color: dark ? AppColors.violetLight : p.dim,
                  ),
                ),
                // Sarakta hua knob — andar ka icon bhi morph hota hai.
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeInOut,
                  left: dark ? _pillW - _knob - 3 : 3,
                  top: (_pillH - _knob) / 2,
                  child: Container(
                    width: _knob,
                    height: _knob,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.violetLight, AppColors.violetDeep],
                      ),
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      transitionBuilder: (child, anim) => ScaleTransition(
                        scale: anim,
                        child: FadeTransition(opacity: anim, child: child),
                      ),
                      child: Icon(
                        dark
                            ? Icons.dark_mode_rounded
                            : Icons.wb_sunny_rounded,
                        key: ValueKey(dark),
                        size: 17,
                        color: AppColors.onViolet,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
