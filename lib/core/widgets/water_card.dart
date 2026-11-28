import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Liquid Water Glass card — safed glass satah, halki aqua kinari,
/// upar se safed chamak aur neeche aqua-neeli naram parchhaai.
/// User ki bheji liquid search-bar tasveer wala bhaav.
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
  }) {
    final p = paletteOf(context);
    return BoxDecoration(
      color: color ?? p.surface,
      borderRadius: borderRadius,
      border: Border.all(color: p.border),
      boxShadow: [
        // Upar-bayein safed chamak — glass ka ubhra ehsaas.
        BoxShadow(
          color: p.shadowLight,
          offset: const Offset(-2, -2),
          blurRadius: 6,
        ),
        // Neeche aqua-neeli naram parchhaai.
        BoxShadow(
          color: p.shadowDark,
          offset: const Offset(0, 8),
          blurRadius: 20,
        ),
      ],
    );
  }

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
      child: inner,
    );
  }
}

/// Aqua gradient wala mukhya button — #38BDF8 → #0284C7,
/// neeche halka aqua glow, safed text. Pill/gol kinare water style me.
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
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: enabled
              ? const [AppColors.aquaLight, AppColors.aqua]
              : [p.trackOff, p.trackOff],
        ),
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: AppColors.aqua.withOpacity(0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(999),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
        ),
      ),
    );
  }
}

/// Paani ki lahar + boondon wala background painter —
/// upar aur neeche halki behti lahar, idhar-udhar chhoti boondein.
class WaterWavePainter extends CustomPainter {
  final Color waveColor;
  final Color dropColor;
  const WaterWavePainter({required this.waveColor, required this.dropColor});

  @override
  void paint(Canvas canvas, Size size) {
    final wave = Paint()..color = waveColor;
    // Upar ki lahar
    final top = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, 26);
    for (var x = size.width; x >= 0; x -= 8) {
      final y = 26 + math.sin(x / 55) * 10;
      top.lineTo(x, y);
    }
    top.close();
    canvas.drawPath(top, wave);
    // Neeche ki lahar
    final bottom = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, size.height - 34);
    for (var x = size.width; x >= 0; x -= 8) {
      final y = size.height - 34 + math.cos(x / 65) * 12;
      bottom.lineTo(x, y);
    }
    bottom.close();
    canvas.drawPath(bottom, wave);
    // Boondein — nishchit jagahen (layout sthir rahe isliye seed jaisi soochi)
    final drop = Paint()..color = dropColor;
    const spots = [
      [0.08, 0.13, 5.0],
      [0.88, 0.09, 7.0],
      [0.78, 0.21, 4.0],
      [0.14, 0.82, 6.0],
      [0.92, 0.78, 5.0],
      [0.62, 0.90, 4.0],
      [0.30, 0.06, 4.0],
      [0.45, 0.94, 5.0],
    ];
    for (final s in spots) {
      canvas.drawCircle(
          Offset(s[0] * size.width, s[1] * size.height), s[2], drop);
    }
  }

  @override
  bool shouldRepaint(covariant WaterWavePainter oldDelegate) =>
      oldDelegate.waveColor != waveColor || oldDelegate.dropColor != dropColor;
}

/// Scaffold jiska background water gradient + lahar/boondein hai.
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
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [p.bgTop, p.bgBottom],
          ),
        ),
        child: CustomPaint(
          painter: WaterWavePainter(
            waveColor: Colors.white.withOpacity(0.35),
            dropColor: AppColors.aquaLight.withOpacity(0.20),
          ),
          child: body,
        ),
      ),
    );
  }
}

/// Liquid glass search pill — user ki tasveer jaisi: safed gol pill,
/// halki aqua kinari, andar search icon aur saaf parchhaai.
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
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: p.border, width: 1.4),
        boxShadow: [
          BoxShadow(
            color: AppColors.aqua.withOpacity(0.16),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
          const BoxShadow(
            color: Color(0xE6FFFFFF),
            blurRadius: 4,
            offset: Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 18),
          const Icon(AppIcons.drop, size: 20, color: AppColors.aquaLight),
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
            child: Icon(AppIcons.search, size: 24, color: AppColors.aquaDeep),
          ),
        ],
      ),
    );
  }
}
