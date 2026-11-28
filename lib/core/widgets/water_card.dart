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

/// Liquid glass search pill — user ki reference tasveer **bina kisi
/// badlav ke**: usi tasveer ko pill ke chaaron ore **tight crop** karke
/// (assets/images/search_reference.webp, 694×203 — asal 735×394 se
/// rows 90–293, cols 18–712; user ki bheji patli patti se template-match
/// karke naapa gaya) base banaya gaya hai — safed glass pill se sati
/// hui glossy neeli liquid lahar, aas-paas boondein, daayein divider +
/// magnifier, sab tasveer ka hai.
/// Tasveer ke pill par chhapa shabd ("Searchralism") asal input se
/// dhakta hai: pill ke andar ke rang se mila ek patch us shabd ko
/// dhakta hai aur usi jagah par asal TextField overlay hai — dikhai
/// 100% wahi, likhna/search asal. Magnifier wali jagah par tap =
/// search submit.
class LiquidSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final bool readOnly;
  final FocusNode? focusNode;

  const LiquidSearchBar({
    super.key,
    required this.controller,
    required this.hint,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    this.focusNode,
  });

  // Tight-cropped reference (694×203) me pill ki sthiti — asal
  // 735×394 wale maape anshon ko crop ke hisaab se badla hua:
  static const _pillLeft = 0.1255; // pill ka baayein kinara / chaudai
  static const _pillRight = 0.9082; // pill ka daayein kinara / chaudai
  static const _pillTop = 0.3184; // pill ka upar kinara / unchai
  static const _pillBottom = 0.6824; // pill ka neeche kinara / unchai
  static const _dividerX = 0.7567; // divider ki jagah / chaudai
  static const _textX = 0.1838; // chhape shabd ki shuruaat / chaudai

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = w * 203 / 694;
        final pillTop = h * _pillTop;
        final pillH = h * (_pillBottom - _pillTop);
        const ink = Color(0xFF10222E);
        return SizedBox(
          height: h,
          child: Stack(
            children: [
              // Asal reference tasveer — liquid, boondein, pill, sab wahi.
              Positioned.fill(
                child: Image.asset(
                  'assets/images/search_reference.webp',
                  fit: BoxFit.fill,
                ),
              ),
              // Chhapa shabd dhakne wala patch — pill ke andar ke rang
              // (naapa hua ~ (211,224,237)) se mila hua; daayein taraf
              // dheere-dheere tasveer me ghul jata hai.
              Positioned(
                left: w * (_pillLeft + 0.008),
                top: pillTop + pillH * 0.10,
                width: w * 0.3813,
                height: pillH * 0.80,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(pillH * 0.40),
                    ),
                    gradient: const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFFD3E1EE),
                        Color(0xFFD3E1EE),
                        Color(0x00D3E1EE),
                      ],
                      stops: [0.0, 0.70, 1.0],
                    ),
                  ),
                ),
              ),
              // Asal input — pill ke andar, chhape shabd ki hi jagah se.
              Positioned(
                left: w * _textX,
                right: w * (1 - _dividerX + 0.006),
                top: pillTop,
                height: pillH,
                child: Center(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    readOnly: readOnly,
                    onTap: onTap,
                    onChanged: onChanged,
                    onSubmitted: onSubmitted,
                    textInputAction: TextInputAction.search,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: pillH * 0.63,
                      color: ink,
                      height: 1.1,
                    ),
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: TextStyle(
                        fontSize: pillH * 0.63,
                        color: ink.withOpacity(0.55),
                        height: 1.1,
                      ),
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 2),
                    ),
                  ),
                ),
              ),
              // Magnifier par tap = search submit (tasveer ka magnifier
              // hi dikhta hai, upar sirf tap ki jagah hai).
              Positioned(
                left: w * (_dividerX + 0.006),
                right: w * (1 - _pillRight - 0.006),
                top: pillTop,
                height: pillH,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSubmitted?.call(controller.text),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
