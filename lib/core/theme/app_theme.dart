import 'package:flutter/material.dart';

/// Raasta Design System — v4 Antim §10 ke tokens.
/// Rang: Teal #0F766E (signature), haldi #B45309 sirf highlight.
/// Font: Noto Sans Devanagari (bundle) + Noto Sans fallback. Sirf Regular/Bold.
/// Body 17sp, line-height ~1.65. Har button kam se kam 48x48dp.
/// Icons: ek hi set — Material Icons (AppIcons ke dwara). Controls me emoji nahi.
abstract final class AppColors {
  static const teal = Color(0xFF0F766E);
  static const tealDark = Color(0xFF5EC9B8);
  static const haldi = Color(0xFFB45309);
  static const success = Color(0xFF15803D);
  static const error = Color(0xFFB91C1C);
  static const warningText = Color(0xFF92400E);
  static const warningBg = Color(0xFFFEF3C7);
}

/// Ek hi icon set ka niyam code me: saare icon sirf yahin se aayenge.
abstract final class AppIcons {
  static const home = Icons.home_rounded;
  static const routes = Icons.route_rounded;
  static const myPath = Icons.flag_rounded;
  static const me = Icons.person_rounded;
  static const door = Icons.meeting_room_rounded;
  static const course = Icons.school_rounded;
  static const step = Icons.stairs_rounded;
  static const exam = Icons.edit_note_rounded;
  static const career = Icons.work_rounded;
  static const choice = Icons.fork_right_rounded;
  static const time = Icons.schedule_rounded;
  static const entrance = Icons.login_rounded;
  static const noEntrance = Icons.check_circle_rounded;
  static const lowCost = Icons.savings_rounded;
  static const stateWarn = Icons.location_on_rounded;
  static const building = Icons.construction_rounded;
  static const back = Icons.arrow_back_rounded;
  static const forward = Icons.arrow_forward_rounded;
  static const listen = Icons.volume_up_rounded;
  static const alert = Icons.warning_amber_rounded;
  static const shield = Icons.verified_user_rounded;
  static const doc = Icons.description_rounded;
  static const calendar = Icons.calendar_month_rounded;
  static const swap = Icons.swap_horiz_rounded;
  static const add = Icons.add_rounded;
  static const check = Icons.check_rounded;
  static const family = Icons.groups_rounded;

  // Har field/raaste ki apni pehchan (logo) — node_icons.dart inhe node id se
  // chunata hai. Set wahi ek hai: Material Icons.
  static const calculator = Icons.calculate_rounded;
  static const chart = Icons.trending_up_rounded;
  static const flask = Icons.science_rounded;
  static const biotech = Icons.biotech_rounded;
  static const medical = Icons.medical_services_rounded;
  static const heartPulse = Icons.monitor_heart_rounded;
  static const gear = Icons.engineering_rounded;
  static const machine = Icons.precision_manufacturing_rounded;
  static const tools = Icons.handyman_rounded;
  static const wrench = Icons.build_rounded;
  static const blocks = Icons.build_circle_rounded;
  static const bolt = Icons.bolt_rounded;
  static const code = Icons.code_rounded;
  static const scales = Icons.balance_rounded;
  static const gavel = Icons.gavel_rounded;
  static const bank = Icons.account_balance_rounded;
  static const defence = Icons.military_tech_rounded;
  static const palette = Icons.palette_rounded;
  static const designPen = Icons.design_services_rounded;
  static const briefcase = Icons.business_center_rounded;
  static const sports = Icons.sports_soccer_rounded;
  static const book = Icons.menu_book_rounded;
  static const badge = Icons.badge_rounded;
  static const premium = Icons.workspace_premium_rounded;
  static const factCheck = Icons.fact_check_rounded;
}

ThemeData buildRaastaTheme({required bool dark}) {
  final scheme = dark
      ? const ColorScheme.dark(
          primary: AppColors.tealDark,
          onPrimary: Color(0xFF06231F),
          secondary: AppColors.haldi,
          error: AppColors.error,
          surface: Color(0xFF121212),
        )
      : const ColorScheme.light(
          primary: AppColors.teal,
          onPrimary: Colors.white,
          secondary: AppColors.haldi,
          error: AppColors.error,
          surface: Colors.white,
        );

  const fontFamily = 'NotoSansDevanagari';
  const fallback = ['NotoSans'];

  const base = TextTheme(
    headlineMedium: TextStyle(
        fontSize: 24, height: 1.4, fontWeight: FontWeight.w700,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    titleLarge: TextStyle(
        fontSize: 20, height: 1.45, fontWeight: FontWeight.w700,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    titleMedium: TextStyle(
        fontSize: 18, height: 1.5, fontWeight: FontWeight.w700,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodyLarge: TextStyle(
        fontSize: 17, height: 1.65,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodyMedium: TextStyle(
        fontSize: 16, height: 1.65,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodySmall: TextStyle(
        fontSize: 14, height: 1.6,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    labelLarge: TextStyle(
        fontSize: 16, height: 1.4, fontWeight: FontWeight.w700,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    textTheme: base,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: dark ? const Color(0xFF121212) : const Color(0xFFF7F7F5),
    cardTheme: CardTheme(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: dark ? Colors.white24 : const Color(0xFFE2E2DE)),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        textStyle: base.labelLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 52),
        textStyle: base.labelLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    chipTheme: ChipThemeData(
      labelStyle: base.bodySmall,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 68,
      labelTextStyle: WidgetStatePropertyAll(base.bodySmall),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      titleTextStyle: base.titleLarge?.copyWith(color: scheme.onSurface),
    ),
  );
}
