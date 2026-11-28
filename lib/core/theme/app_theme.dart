import 'package:flutter/material.dart';

/// Raasta Design System — Obsidian roop (user ke bheje "Obsidian Home"
/// reference se): gehra charcoal-kaala background, ubhre hue soft
/// (neumorphic) cards, baingani (violet) glow accent, bade gol kinare.
/// Do roop hain — Dark (default Obsidian) aur Light (usi design ka ujla
/// roop); user Home header ke toggle se badalta hai, pasand save rehti hai.
/// Font: Noto Sans Devanagari (bundle) + Noto Sans fallback.
/// Body 17sp, line-height ~1.65. Har button kam se kam 48x48dp.
/// Icons: ek hi set — Material Icons (AppIcons ke dwara). Controls me emoji nahi.
abstract final class AppColors {
  // --- Obsidian palette (dark roop ke pakke rang) ---
  static const bgTop = Color(0xFF1B1B26); // gradient upar
  static const bgBottom = Color(0xFF14141C); // gradient neeche
  static const surface = Color(0xFF24242F); // card surface
  static const surfaceHigh = Color(0xFF2A2A38); // ubhra hua / muted bubble
  static const heroTint = Color(0xFF2B2745); // violet-mila hero card
  static const selectedTint = Color(0xFF322D4E); // chuna hua card
  static const violet = Color(0xFF9D8CFF); // mukhya accent (dark par)
  static const violetLight = Color(0xFFBCA9FF); // gradient halka sira
  static const violetDeep = Color(0xFF7E6BFF); // gradient gehra sira / light par accent
  static const onViolet = Color(0xFF251B4D); // violet par gehra text
  static const ink = Color(0xFFF4F3FA); // mukhya text (dark)
  static const dim = Color(0xFF9B99AD); // halka text (dark)
  static const cardBorder = Color(0x0DFFFFFF); // rgba(255,255,255,0.05)
  static const trackOff = Color(0xFF34343F); // toggle/slider band haal (dark)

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

/// Ek mode ke saare surface/text rang — Dark Obsidian aur usi ka Light roop.
/// Widgets rang yahin se lein (paletteOf), taaki toggle par poora app
/// ek saath badle.
class ObsidianPalette {
  final Color bgTop;
  final Color bgBottom;
  final Color surface;
  final Color surfaceHigh;
  final Color heroTint;
  final Color selectedTint;
  final Color ink;
  final Color dim;
  final Color border;
  final Color shadowLight;
  final Color shadowDark;
  final Color trackOff;
  final Color inputFill;
  final Color warningBg;
  final Color warningText;
  final Color success;

  const ObsidianPalette({
    required this.bgTop,
    required this.bgBottom,
    required this.surface,
    required this.surfaceHigh,
    required this.heroTint,
    required this.selectedTint,
    required this.ink,
    required this.dim,
    required this.border,
    required this.shadowLight,
    required this.shadowDark,
    required this.trackOff,
    required this.inputFill,
    required this.warningBg,
    required this.warningText,
    required this.success,
  });

  static const dark = ObsidianPalette(
    bgTop: AppColors.bgTop,
    bgBottom: AppColors.bgBottom,
    surface: AppColors.surface,
    surfaceHigh: AppColors.surfaceHigh,
    heroTint: AppColors.heroTint,
    selectedTint: AppColors.selectedTint,
    ink: AppColors.ink,
    dim: AppColors.dim,
    border: AppColors.cardBorder,
    shadowLight: Color(0x0DFFFFFF),
    shadowDark: Color(0x80000000),
    trackOff: AppColors.trackOff,
    inputFill: Color(0xFF1E1E28),
    warningBg: AppColors.warningBg,
    warningText: AppColors.warningText,
    success: AppColors.success,
  );

  /// Light roop — safed/halka background, safed soft cards,
  /// accent wahi violet (gehra #7E6BFF taaki safed par saaf dikhe),
  /// gehra text.
  static const light = ObsidianPalette(
    bgTop: Color(0xFFF8F8FB),
    bgBottom: Color(0xFFEFF0F5),
    surface: Colors.white,
    surfaceHigh: Color(0xFFF1F1F6),
    heroTint: Color(0xFFECE9FF),
    selectedTint: Color(0xFFE3DEFF),
    ink: Color(0xFF1D1B2E),
    dim: Color(0xFF6E6C82),
    border: Color(0x14000000),
    shadowLight: Color(0xE6FFFFFF),
    shadowDark: Color(0x4DA3B1C6),
    trackOff: Color(0xFFDCDCE6),
    inputFill: Color(0xFFF1F1F6),
    warningBg: Color(0xFFFEF3C7),
    warningText: Color(0xFF92400E),
    success: Color(0xFF15803D),
  );
}

ObsidianPalette paletteFor(Brightness b) =>
    b == Brightness.dark ? ObsidianPalette.dark : ObsidianPalette.light;

ObsidianPalette paletteOf(BuildContext context) =>
    paletteFor(Theme.of(context).brightness);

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

/// Theme banata hai — [dark] true = Obsidian dark (default),
/// false = usi design ka Light roop.
ThemeData buildRaastaTheme({required bool dark}) {
  final p = dark ? ObsidianPalette.dark : ObsidianPalette.light;
  final accent = dark ? AppColors.violet : AppColors.violetDeep;
  final onAccent = dark ? AppColors.onViolet : Colors.white;

  final scheme = dark
      ? const ColorScheme.dark(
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
        )
      : ColorScheme.light(
          primary: AppColors.violetDeep,
          onPrimary: Colors.white,
          primaryContainer: ObsidianPalette.light.selectedTint,
          onPrimaryContainer: ObsidianPalette.light.ink,
          secondary: AppColors.violetDeep,
          onSecondary: Colors.white,
          error: const Color(0xFFB91C1C),
          onError: Colors.white,
          surface: Colors.white,
          onSurface: ObsidianPalette.light.ink,
          onSurfaceVariant: ObsidianPalette.light.dim,
        );

  const fontFamily = 'NotoSansDevanagari';
  const fallback = ['NotoSans'];

  final base = TextTheme(
    headlineMedium: TextStyle(
        fontSize: 24, height: 1.4, fontWeight: FontWeight.w700,
        color: p.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    titleLarge: TextStyle(
        fontSize: 20, height: 1.45, fontWeight: FontWeight.w700,
        color: p.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    titleMedium: TextStyle(
        fontSize: 18, height: 1.5, fontWeight: FontWeight.w700,
        color: p.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodyLarge: TextStyle(
        fontSize: 17, height: 1.65, color: p.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodyMedium: TextStyle(
        fontSize: 16, height: 1.65, color: p.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    bodySmall: TextStyle(
        fontSize: 14, height: 1.6, color: p.dim,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
    labelLarge: TextStyle(
        fontSize: 16, height: 1.4, fontWeight: FontWeight.w700,
        color: p.ink,
        fontFamily: fontFamily, fontFamilyFallback: fallback),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: dark ? Brightness.dark : Brightness.light,
    colorScheme: scheme,
    textTheme: base,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: p.bgBottom,
    cardTheme: CardTheme(
      elevation: 0,
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: p.border),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        backgroundColor: accent,
        foregroundColor: onAccent,
        textStyle: base.labelLarge?.copyWith(color: onAccent),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 52),
        foregroundColor: dark ? AppColors.violetLight : AppColors.violetDeep,
        textStyle: base.labelLarge?.copyWith(
            color: dark ? AppColors.violetLight : AppColors.violetDeep),
        side: BorderSide(color: accent.withOpacity(0.55)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
          foregroundColor:
              dark ? AppColors.violetLight : AppColors.violetDeep),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: p.surfaceHigh,
      selectedColor: p.selectedTint,
      labelStyle: base.bodySmall?.copyWith(color: p.ink),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      side: BorderSide(color: p.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? (dark ? const Color(0xFFE9E4FF) : Colors.white)
              : p.dim),
      trackColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? AppColors.violetDeep
              : p.trackOff),
      trackOutlineColor:
          const WidgetStatePropertyAll(Colors.transparent),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.violetDeep,
      inactiveTrackColor: p.trackOff,
      thumbColor: dark ? AppColors.violetLight : AppColors.violetDeep,
      overlayColor: const Color(0x299D8CFF),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? accent : Colors.transparent),
      checkColor: WidgetStatePropertyAll(onAccent),
      side: BorderSide(color: p.dim, width: 1.6),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? accent : p.dim),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: accent,
      linearTrackColor: p.trackOff,
      circularTrackColor: p.trackOff,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      labelTextStyle: WidgetStatePropertyAll(base.bodySmall),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: p.bgTop,
      foregroundColor: p.ink,
      elevation: 0,
      titleTextStyle: base.titleLarge?.copyWith(color: p.ink),
    ),
    tabBarTheme: TabBarTheme(
      labelColor: accent,
      unselectedLabelColor: p.dim,
      indicatorColor: accent,
    ),
    dividerTheme: DividerThemeData(
        color: dark ? const Color(0x14FFFFFF) : const Color(0x14000000)),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.inputFill,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: p.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: p.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: accent, width: 1.4),
      ),
    ),
  );
}
