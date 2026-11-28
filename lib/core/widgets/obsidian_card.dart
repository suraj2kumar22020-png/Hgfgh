import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Obsidian neumorphic card — reference ("Obsidian Home") wala ubhra hua
/// soft card: card surface, 1px halki kinari, upar-bayein halki safed
/// roshni aur neeche-dayein gehri kaali parchhaai, bade gol kinare.
class ObsidianCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? color;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;

  const ObsidianCard({
    super.key,
    required this.child,
    this.onTap,
    this.color,
    this.margin,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
  });

  static BoxDecoration decoration({
    Color? color,
    BorderRadius borderRadius =
        const BorderRadius.all(Radius.circular(24)),
  }) {
    return BoxDecoration(
      color: color ?? AppColors.surface,
      borderRadius: borderRadius,
      border: Border.all(color: AppColors.cardBorder),
      boxShadow: const [
        // Upar-bayein halki safed roshni — ubhra hua ehsaas.
        BoxShadow(
          color: Color(0x0DFFFFFF),
          offset: Offset(-3, -3),
          blurRadius: 8,
        ),
        // Neeche-dayein gehri kaali parchhaai.
        BoxShadow(
          color: Color(0x80000000),
          offset: Offset(5, 8),
          blurRadius: 18,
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
      decoration: decoration(color: color, borderRadius: borderRadius),
      child: inner,
    );
  }
}

/// Violet gradient wala mukhya button — reference ke chune hue chip jaisa:
/// #BCA9FF → #7E6BFF gradient, neeche violet glow, gehra text.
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
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: enabled
              ? const [AppColors.violetLight, AppColors.violetDeep]
              : const [AppColors.trackOff, AppColors.trackOff],
        ),
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: AppColors.violet.withOpacity(0.45),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(16),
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
                      color: enabled ? AppColors.onViolet : AppColors.dim),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: enabled ? AppColors.onViolet : AppColors.dim,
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

/// Scaffold jiska background Obsidian gradient hai —
/// upar #1B1B26, neeche #14141C (reference jaisa).
class ObsidianScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;

  const ObsidianScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.bgTop, AppColors.bgBottom],
          ),
        ),
        child: body,
      ),
    );
  }
}
