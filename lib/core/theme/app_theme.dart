import 'package:flutter/material.dart';

/// Raasta Design System — **Search-Style Final** (user ki FINAL pasand,
/// 2026-11-30): preview page `raasta-home-search-style-preview` wali
/// style poore app par — user ki bheji liquid search pill wali tasveer
/// se pakki hui values:
///   • Saara text ek hi **slate grey #5A6D7E** (pill ke "Search any
///     field…" text jaisa — kaala/charcoal nahi)
///   • Saare borders **grey rim #93A7B6**, ~2px, gol kone
///   • Har element ke neeche **naram neeli-grey parchhaai**
///     (0 14px 28px rgba(74,104,130,0.18) + 0 4px 10px rgba(74,104,130,0.10))
///     aur andar upar safed highlight — tairta hua glass asar
///   • Font **Nunito** (gol-kinare wala rounded sans); Devanagari ke
///     liye Noto Sans Devanagari fallback
///   • Paani wala halka aqua mahaul background/liquid art me bana hai;
///     aqua sirf accent (progress, path glow, toggle on) ke roop me.
/// Ek hi theme hai — koi dark mode nahi; [buildRaastaTheme] ka `dark`
/// param sirf purane calls/tests ke liye rakha hai, dono haal me yahi
/// theme banta hai.
/// Body 17sp, line-height ~1.65. Har button kam se kam 48x48dp.
abstract final class AppColors {
  // --- Search-Style Final palette (v0.6.0) ---
  static const bgTop = Color(0xFFF4FAFC); // gradient upar — sabse halka aqua
  static const bgBottom = Color(0xFFE2EFF5); // gradient neeche — gehra sira
  static const surface = Color(0xFFFFFFFF); // glass card
  static const surfaceHigh = Color(0xFFE9F2F7); // ubhra hua / muted bubble
  static const heroTint = Color(0xFFE2EFF5); // halka slate-aqua hero card
  static const selectedTint = Color(0xFFDCEBF2); // chuna hua card (chip .on)
  static const aqua = Color(0xFF0284C7); // accent (sirf kaam ke sthan par)
  static const aquaLight = Color(0xFF38BDF8); // gradient halka sira
  static const aquaDeep = Color(0xFF0369A1); // gradient gehra sira
  static const onAqua = Color(0xFFFFFFFF); // aqua gradient par safed text
  static const ink = Color(0xFF5A6D7E); // SAAARA text — slate grey (FINAL)
  static const dim = Color(0xFF6E8496); // halka slate (usi parivaar ka)
  static const cardBorder = Color(0xFF93A7B6); // grey rim (FINAL)
  static const rim = Color(0xFF93A7B6); // wahi grey rim — borders ke liye
  static const fillTop = Color(0xFFFBFDFE); // gloss fill upar
  static const fillBottom = Color(0xFFE9F2F7); // gloss fill neeche
  static const softShadow = Color(0x2E4A6882); // rgba(74,104,130,0.18)
  static const softShadow2 = Color(0x1A4A6882); // rgba(74,104,130,0.10)
  static const trackOff = Color(0xFFDCE7EE); // toggle/slider band haal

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

  /// Search-Style Final — slate text, grey rim, naram neeli-grey
  /// parchhaai, halka aqua mahaul.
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
    shadowDark: AppColors.softShadow,
    trackOff: AppColors.trackOff,
    inputFill: Color(0xFFF4FAFC),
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

  const fontFamily = 'Nunito';
  const fallback = ['NotoSansDevanagari', 'NotoSans'];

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
      shadowColor: AppColors.softShadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.rim, width: 2),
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
        foregroundColor: p.ink,
        textStyle: base.labelLarge?.copyWith(color: p.ink),
        side: const BorderSide(color: AppColors.rim, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: p.ink),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: p.surfaceHigh,
      selectedColor: p.selectedTint,
      labelStyle: base.bodySmall?.copyWith(color: p.ink),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      side: const BorderSide(color: AppColors.rim, width: 1.5),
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
      side: const BorderSide(color: AppColors.rim, width: 2),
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
        borderSide: const BorderSide(color: AppColors.rim, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: const BorderSide(color: AppColors.rim, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: const BorderSide(color: AppColors.aqua, width: 2),
      ),
    ),
  );
}
