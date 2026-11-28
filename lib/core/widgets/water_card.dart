import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Liquid Water Glass — asal bhaav (user ki reference tasveer se):
/// photo-real liquid art (assets) + glass satahon par gloss sheen,
/// chamakti safed rim aur gehri naram aqua parchhaai.
/// Flat rang ka istemal sirf aadhaar ke liye hai; pehchan liquid se hai.

/// Upar se girti safed roshni — glass ki chamak (sheen).
/// Content ke peeche rehti hai taaki text saaf rahe.
class GlassSheen extends StatelessWidget {
  final BorderRadius borderRadius;
  final double strength;
  const GlassSheen({
    super.key,
    required this.borderRadius,
    this.strength = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white.withOpacity(0.55 * strength),
                Colors.white.withOpacity(0.10 * strength),
                Colors.white.withOpacity(0.0),
              ],
              stops: const [0.0, 0.28, 0.62],
            ),
          ),
        ),
      ),
    );
  }
}

/// Glass card ki sajawat — gradient satah (upar safed, neeche halki
/// aqua), chamakti rim, do-parat parchhaai (gehri aqua + safed glow).
BoxDecoration glassDecoration(
  BuildContext context, {
  Color? color,
  BorderRadius borderRadius = const BorderRadius.all(Radius.circular(24)),
}) {
  final p = paletteOf(context);
  final base = color ?? p.surface;
  return BoxDecoration(
    borderRadius: borderRadius,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white,
        base,
        Color.lerp(base, AppColors.aquaLight, 0.10)!,
      ],
      stops: const [0.0, 0.45, 1.0],
    ),
    border: Border.all(color: Colors.white.withOpacity(0.95), width: 1.2),
    boxShadow: [
      // Gehri aqua parchhaai — card zameen se ubhra lage.
      BoxShadow(
        color: AppColors.aquaDeep.withOpacity(0.16),
        offset: const Offset(0, 10),
        blurRadius: 24,
      ),
      // Halki neeli aabha chaaron ore.
      BoxShadow(
        color: AppColors.aqua.withOpacity(0.10),
        offset: const Offset(0, 3),
        blurRadius: 10,
      ),
      // Upar safed glow — glass ka kinara roshni pakadta hai.
      BoxShadow(
        color: p.shadowLight,
        offset: const Offset(0, -1),
        blurRadius: 5,
      ),
    ],
  );
}

/// Liquid Water Glass card.
class WaterCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? color;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;

  const WaterCard({
    super.key,
    required this.child,
    this.onTap,
    this.color,
    this.margin,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
  });

  static BoxDecoration decoration(
    BuildContext context, {
    Color? color,
    BorderRadius borderRadius =
        const BorderRadius.all(Radius.circular(24)),
  }) =>
      glassDecoration(context, color: color, borderRadius: borderRadius);

  @override
  Widget build(BuildContext context) {
    final inner = Material(
      type: MaterialType.transparency,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? child
          : InkWell(onTap: onTap, child: child),
    );
    return Container(
      margin:
          margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: decoration(context, color: color, borderRadius: borderRadius),
      child: Stack(
        children: [
          GlassSheen(borderRadius: borderRadius),
          inner,
        ],
      ),
    );
  }
}

/// Aqua gradient wala mukhya button — upar glass sheen,
/// neeche gehra aqua glow. Pill aakar water style me.
class GradientButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final IconData? icon;

  const GradientButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final p = paletteOf(context);
    const radius = BorderRadius.all(Radius.circular(999));
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: enabled
              ? const [
                  Color(0xFF7DD3FC),
                  AppColors.aquaLight,
                  AppColors.aqua,
                ]
              : [p.trackOff, p.trackOff],
          stops: enabled ? const [0.0, 0.45, 1.0] : null,
        ),
        border: enabled
            ? Border.all(color: Colors.white.withOpacity(0.55), width: 1)
            : null,
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: AppColors.aqua.withOpacity(0.42),
                  blurRadius: 18,
                  offset: const Offset(0, 7),
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.55),
                  blurRadius: 4,
                  offset: const Offset(0, -1),
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Stack(
            children: [
              if (enabled) const GlassSheen(borderRadius: radius),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      Icon(icon,
                          size: 20,
                          color: enabled ? AppColors.onAqua : p.dim),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: enabled ? AppColors.onAqua : p.dim,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Scaffold jiska background asal liquid art hai —
/// upar/neeche behti chamakti lahar aur boondein (generated asset),
/// us par halka safed-aqua gradient taaki text saaf rahe.
class WaterScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;

  const WaterScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    final p = paletteOf(context);
    return Scaffold(
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [p.bgTop, p.bgBottom],
              ),
            ),
          ),
          Image.asset(
            'assets/images/liquid_bg.webp',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          // Beech ka hissa halka safed — padhne me saaf.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0.10),
                  Colors.white.withOpacity(0.30),
                  Colors.white.withOpacity(0.30),
                  Colors.white.withOpacity(0.06),
                ],
                stops: const [0.0, 0.30, 0.72, 1.0],
              ),
            ),
          ),
          body,
        ],
      ),
    );
  }
}

/// Liquid glass search pill — user ki reference tasveer jaisi banawat:
/// peeche **asal behti liquid lahar** (generated art) jo pill ke upar
/// aur neeche ubharti hai, aas-paas boondein; aage safed glass pill
/// chamakti rim, gloss sheen aur gehri naram parchhaai ke saath.
class LiquidSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final FocusNode? focusNode;

  const LiquidSearchBar({
    super.key,
    required this.controller,
    required this.hint,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final p = paletteOf(context);
    const pillRadius = BorderRadius.all(Radius.circular(999));
    return SizedBox(
      height: 112,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Peeche behti liquid — pill se chaudi, upar-neeche ubhri hui.
          Positioned(
            left: -14,
            right: -14,
            top: 0,
            bottom: 0,
            child: Image.asset(
              'assets/images/liquid_wave.webp',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          // Aage glass pill.
          Positioned(
            left: 6,
            right: 6,
            top: 28,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                borderRadius: pillRadius,
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Color(0xFFF4FBFE),
                    Color(0xFFE8F6FC),
                  ],
                  stops: [0.0, 0.55, 1.0],
                ),
                border:
                    Border.all(color: Colors.white.withOpacity(0.95), width: 1.4),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.aquaDeep.withOpacity(0.28),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                  BoxShadow(
                    color: AppColors.aqua.withOpacity(0.14),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  const GlassSheen(borderRadius: pillRadius, strength: 0.8),
                  Row(
                    children: [
                      const SizedBox(width: 18),
                      const Icon(AppIcons.drop,
                          size: 20, color: AppColors.aquaLight),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: controller,
                          focusNode: focusNode,
                          readOnly: readOnly,
                          onTap: onTap,
                          onChanged: onChanged,
                          style: Theme.of(context).textTheme.bodyLarge,
                          decoration: InputDecoration(
                            hintText: hint,
                            hintStyle: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: p.dim),
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 26,
                        color: p.border,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Icon(AppIcons.search,
                            size: 24, color: AppColors.aquaDeep),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
