import 'package:flutter/material.dart';

/// Raasta Design System — Obsidian roop (user ke bheje "Obsidian Home"
/// reference se): gehra charcoal-kaala background, ubhre hue soft
/// (neumorphic) cards, baingani (violet) glow accent, bade gol kinare.
/// Font: Noto Sans Devanagari (bundle) + Noto Sans fallback.
/// Body 17sp, line-height ~1.65. Har button kam se kam 48x48dp.
/// Icons: ek hi set — Material Icons (AppIcons ke dwara). Controls me emoji nahi.
abstract final class AppColors {
  // --- Obsidian palette (reference se) ---
  static const bgTop = Color(0xFF1B1B26); // gradient upar
  static const bgBottom = Color(0xFF14141C); // gradient neeche
  static const surface = Color(0xFF24242F); // card surface
  static const surfaceHigh = Color(0xFF2A2A38); // ubhra hua / muted bubble
  static const heroTint = Color(0xFF2B2745); // violet-mila hero card
  static const selectedTint = Color(0xFF322D4E); // chuna hua card
  static const violet = Color(0xFF9D8CFF); // mukhya accent
  static const violetLight = Color(0xFFBCA9FF); // gradient halka sira
  static const violetDeep = Color(0xFF7E6BFF); // gradient gehra सिरा
  static const onViolet = Color(0xFF251B4D); // violet par gehra text
  static const ink = Color(0xFFF4F3FA); // mukhya text
  static const dim = Color(0xFF9B99AD); // halka text
  static const cardBorder = Color(0x0DFFFFFF); // rgba(255,255,255,0.05)
  static const trackOff = Color(0xFF34343F); // toggle/slider band haal

  // --- Semantic rang (dark background par padhne layak roop) ---
  static const success = Color(0xFF4ADE80);
  static const error = Color(0xFFF87171);
  static const warningText = Color(0xFFFBBF24);
  static const warningBg = Color(0xFF2E2410);

  // --- Purane pehchan rang — data ke roop me bane rahe ---
  // (profile avatar ke rang profile.dart me hain; node pehchan ke kuch rang
  //  node_icons.dart me inhi ko istemal karte hain — field ki pehchan wahi hai.)
  static const teal = Color(0xFF0F766E);
  static const tealDark = Color(0xFF5EC9B8);
  static const haldi = Color(0xFFB45309);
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

/// App ka ek hi roop hai — Obsidian dark. [dark] param purane callers ke
/// liye rakha hai; dono haal me yahi theme banta hai, taaki system light
/// mode par bhi kahin purana teal look na bache.
ThemeData buildRaastaTheme({required bool dark}) {
  const scheme = ColorScheme.dark(
    primary: AppColors.violet,
    onPrimary: AppColors.onViolet,
    primaryContainer: AppColors.selectedTint,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.violetLight,
    onSecondary: AppColors.onViolet,
    error: AppColors.error,
    onError: Color(0xFF2A0E0E),
    surface: AppColors.surface,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.dim,
  );

  const fontFamily = 'NotoSansDevanagari';
  const fallback = ['NotoSans'];

  const base = TextTheme(
    headlineMedium: TextStyle(
        fontSize: 24, height: 1.4, fontWeight: FontWeight.w700,
        color: AppColors.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    titleLarge: TextStyle(
        fontSize: 20, height: 1.45, fontWeight: FontWeight.w700,
        color: AppColors.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    titleMedium: TextStyle(
        fontSize: 18, height: 1.5, fontWeight: FontWeight.w700,
        color: AppColors.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodyLarge: TextStyle(
        fontSize: 17, height: 1.65, color: AppColors.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodyMedium: TextStyle(
        fontSize: 16, height: 1.65, color: AppColors.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodySmall: TextStyle(
        fontSize: 14, height: 1.6, color: AppColors.dim,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    labelLarge: TextStyle(
        fontSize: 16, height: 1.4, fontWeight: FontWeight.w700,
        color: AppColors.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: scheme,
    textTheme: base,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: AppColors.bgBottom,
    cardTheme: CardTheme(
      elevation: 0,
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        backgroundColor: AppColors.violet,
        foregroundColor: AppColors.onViolet,
        textStyle: base.labelLarge?.copyWith(color: AppColors.onViolet),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 52),
        foregroundColor: AppColors.violetLight,
        textStyle: base.labelLarge?.copyWith(color: AppColors.violetLight),
        side: BorderSide(color: AppColors.violet.withOpacity(0.55)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.violetLight),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceHigh,
      selectedColor: AppColors.selectedTint,
      labelStyle: base.bodySmall?.copyWith(color: AppColors.ink),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      side: const BorderSide(color: AppColors.cardBorder),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? const Color(0xFFE9E4FF)
              : AppColors.dim),
      trackColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? AppColors.violetDeep
              : AppColors.trackOff),
      trackOutlineColor:
          const WidgetStatePropertyAll(Colors.transparent),
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: AppColors.violet,
      inactiveTrackColor: AppColors.trackOff,
      thumbColor: AppColors.violetLight,
      overlayColor: Color(0x299D8CFF),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? AppColors.violet
              : Colors.transparent),
      checkColor: const WidgetStatePropertyAll(AppColors.onViolet),
      side: const BorderSide(color: AppColors.dim, width: 1.6),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? AppColors.violet
              : AppColors.dim),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.violet,
      linearTrackColor: AppColors.trackOff,
      circularTrackColor: AppColors.trackOff,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      labelTextStyle: WidgetStatePropertyAll(base.bodySmall),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.bgTop,
      foregroundColor: AppColors.ink,
      elevation: 0,
      titleTextStyle: base.titleLarge?.copyWith(color: AppColors.ink),
    ),
    tabBarTheme: const TabBarTheme(
      labelColor: AppColors.violet,
      unselectedLabelColor: AppColors.dim,
      indicatorColor: AppColors.violet,
    ),
    dividerTheme: const DividerThemeData(color: Color(0x14FFFFFF)),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1E1E28),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.cardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.cardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.violet, width: 1.4),
      ),
    ),
  );
}
