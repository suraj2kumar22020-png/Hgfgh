import 'package:flutter/material.dart';

/// Raasta Design System — **Liquid Water Glass** (FINAL style lock,
/// user ka order 2026-11-28): user ki bheji hui liquid-water search bar
/// wali tasveer se — halka aqua-neela/safed theme, paani ki boondon aur
/// behti lahar wala bhaav, glass pill aakar har cheez me (border, button,
/// card, chip, toggle, search, bottom nav).
/// Ek hi theme hai — koi dark mode nahi; [buildRaastaTheme] ka `dark`
/// param sirf purane calls/tests ke liye rakha hai, dono haal me yahi
/// water theme banta hai.
/// Font: Noto Sans Devanagari (bundle) + Noto Sans fallback.
/// Body 17sp, line-height ~1.65. Har button kam se kam 48x48dp.
abstract final class AppColors {
  // --- Liquid Water Glass palette (FINAL) ---
  static const bgTop = Color(0xFFF2FAFE); // gradient upar — sabse halka aqua
  static const bgBottom = Color(0xFFD8EFFA); // gradient neeche — gehra aqua
  static const surface = Color(0xFFFFFFFF); // glass card
  static const surfaceHigh = Color(0xFFE9F6FC); // ubhra hua / muted bubble
  static const heroTint = Color(0xFFD6F0FD); // aqua-mila hero card
  static const selectedTint = Color(0xFFC7E9FB); // chuna hua card
  static const aqua = Color(0xFF0284C7); // mukhya accent
  static const aquaLight = Color(0xFF38BDF8); // gradient halka sira
  static const aquaDeep = Color(0xFF0369A1); // gradient gehra sira
  static const onAqua = Color(0xFFFFFFFF); // aqua gradient par safed text
  static const ink = Color(0xFF0B3B54); // mukhya text — gehra samundari neela
  static const dim = Color(0xFF5E7E90); // halka text
  static const cardBorder = Color(0xFFBEE3F4); // halki aqua kinari
  static const trackOff = Color(0xFFD3EAF5); // toggle/slider band haal

  // --- Semantic rang ---
  static const success = Color(0xFF15803D);
  static const error = Color(0xFFDC2626);
  static const warningText = Color(0xFF8A5A00);
  static const warningBg = Color(0xFFFFF4D6);

  // --- Purane pehchan rang — data/test ke roop me bane rahe ---
  // (profile avatar ke rang profile.dart me hain; node pehchan ke kuch rang
  //  node_icons.dart me inhi ko istemal karte hain — field ki pehchan wahi hai.)
  static const teal = Color(0xFF0F766E);
  static const tealDark = Color(0xFF5EC9B8);
  static const haldi = Color(0xFFB45309);
  // Purana violet — sirf kuch purane widgets ke compile ke liye bacha hai;
  // naye UI me aqua hi chalega.
  static const violet = Color(0xFF9D8CFF);
  static const violetLight = Color(0xFFBCA9FF);
  static const violetDeep = Color(0xFF7E6BFF);
  static const onViolet = Color(0xFF251B4D);
}

/// App ke saare surface/text rang — ek hi Water roop hai.
/// Widgets rang yahin se lein (paletteOf).
class WaterPalette {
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

  const WaterPalette({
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

  /// Liquid Water Glass — halka aqua/safed, glass kinarein,
  /// aqua-neeli naram parchhaaiyaan.
  static const water = WaterPalette(
    bgTop: AppColors.bgTop,
    bgBottom: AppColors.bgBottom,
    surface: AppColors.surface,
    surfaceHigh: AppColors.surfaceHigh,
    heroTint: AppColors.heroTint,
    selectedTint: AppColors.selectedTint,
    ink: AppColors.ink,
    dim: AppColors.dim,
    border: AppColors.cardBorder,
    shadowLight: Color(0xE6FFFFFF),
    shadowDark: Color(0x2E4E9BC4),
    trackOff: AppColors.trackOff,
    inputFill: Color(0xFFF0F9FD),
    warningBg: AppColors.warningBg,
    warningText: AppColors.warningText,
    success: AppColors.success,
  );
}

WaterPalette paletteFor(Brightness b) => WaterPalette.water;

WaterPalette paletteOf(BuildContext context) => WaterPalette.water;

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
  static const search = Icons.search_rounded;
  static const language = Icons.language_rounded;
  static const goal = Icons.emoji_events_rounded;
  static const drop = Icons.water_drop_rounded;
  static const close = Icons.close_rounded;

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
  static const agri = Icons.agriculture_rounded;
  static const flight = Icons.flight_rounded;
  static const news = Icons.newspaper_rounded;
  static const mind = Icons.psychology_rounded;
  static const meds = Icons.medication_rounded;
}

/// Theme banata hai — hamesha Liquid Water Glass (halka).
/// [dark] param purane calls ki suvidha ke liye hai; style lock ke baad
/// dono haal me yahi ek theme banta hai.
ThemeData buildRaastaTheme({required bool dark}) {
  const p = WaterPalette.water;
  const accent = AppColors.aqua;
  const onAccent = AppColors.onAqua;

  final scheme = ColorScheme.light(
    primary: AppColors.aqua,
    onPrimary: Colors.white,
    primaryContainer: p.selectedTint,
    onPrimaryContainer: p.ink,
    secondary: AppColors.aquaDeep,
    onSecondary: Colors.white,
    error: AppColors.error,
    onError: Colors.white,
    surface: Colors.white,
    onSurface: p.ink,
    onSurfaceVariant: p.dim,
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
    brightness: Brightness.light,
    colorScheme: scheme,
    textTheme: base,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: p.bgBottom,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: p.ink,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: base.titleLarge,
    ),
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
        foregroundColor: AppColors.aquaDeep,
        textStyle: base.labelLarge?.copyWith(color: AppColors.aquaDeep),
        side: BorderSide(color: accent.withOpacity(0.55)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.aquaDeep),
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
          states.contains(WidgetState.selected) ? Colors.white : p.dim),
      trackColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? AppColors.aqua
              : p.trackOff),
      trackOutlineColor:
          const WidgetStatePropertyAll(Colors.transparent),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.aqua,
      inactiveTrackColor: p.trackOff,
      thumbColor: AppColors.aquaDeep,
      overlayColor: const Color(0x2938BDF8),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? AppColors.aqua
              : Colors.transparent),
      checkColor: const WidgetStatePropertyAll(Colors.white),
      side: BorderSide(color: AppColors.aquaDeep.withOpacity(0.6), width: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.aqua,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.inputFill,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: BorderSide(color: p.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: BorderSide(color: p.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: const BorderSide(color: AppColors.aqua, width: 2),
      ),
    ),
  );
}
