import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/app.dart';
import 'package:raasta/core/data/app_database.dart';
import 'package:raasta/core/providers.dart';
import 'package:raasta/core/theme/app_theme.dart';
import 'package:raasta/core/widgets/water_card.dart';

/// v0.6.0 — Search-Style Final ke design tokens + responsive jaanch.
/// Style pakki values (preview page se): text slate #5A6D7E, rim
/// #93A7B6, font Nunito. Responsive: Home ke upar ke teen hisse
/// (CAREER header + search + compare) har aakar par aadhi screen se
/// zyada nahi; koi screen kisi aakar par overflow nahi karti.
Future<void> untilFound(WidgetTester tester, Finder f, {int tries = 60}) async {
  for (var i = 0; i < tries; i++) {
    if (f.evaluate().isNotEmpty) return;
    await tester.runAsync(() async {
      await Future.delayed(const Duration(milliseconds: 120));
    });
    await tester.pump(const Duration(milliseconds: 60));
  }
  fail('nahi mila: $f');
}

/// Catalog seeding (1,614 nodes) — धीमी VM par kabhi kabhi der lagti
/// hai, isliye search parinaam ke liye lambi prateeksha.
Future<void> untilFoundLong(WidgetTester tester, Finder f) async {
  for (var i = 0; i < 40; i++) {
    if (f.evaluate().isNotEmpty) return;
    await tester.runAsync(() async {
      await Future.delayed(const Duration(milliseconds: 500));
    });
    await tester.pump(const Duration(milliseconds: 100));
  }
  fail('nahi mila (lambi prateeksha ke baad bhi): $f');
}

Future<void> settle(WidgetTester tester) async {
  await tester.runAsync(() async {
    await Future.delayed(const Duration(milliseconds: 400));
  });
  await tester.pump(const Duration(milliseconds: 120));
}

/// Bottom nav ka label dabao — body me waisa hi text ho sakta hai,
/// isliye sabse neeche wala (nav wala) match chuno.
Future<void> tapNav(WidgetTester tester, String label) async {
  final all = find.text(label);
  final n = all.evaluate().length;
  expect(n, greaterThan(0), reason: 'nav label nahi mila: $label');
  var best = 0;
  var bestY = -1.0;
  for (var i = 0; i < n; i++) {
    final y = tester.getBottomLeft(all.at(i)).dy;
    if (y > bestY) {
      bestY = y;
      best = i;
    }
  }
  await tester.tap(all.at(best));
}

/// Fresh app ko English onboarding se Home tak le jao.
Future<void> toHome(WidgetTester tester) async {
  final db = AppDatabase.memory();
  addTearDown(db.close);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: const RaastaApp(),
    ),
  );
  await untilFound(tester, find.text('English'));
  await tester.tap(find.text('English'));
  await untilFound(tester, find.text('Welcome!'));
  final nameField = find.byType(TextField).first;
  await tester.ensureVisible(nameField);
  await tester.pump(const Duration(milliseconds: 100));
  await tester.tap(nameField);
  await tester.pump(const Duration(milliseconds: 150));
  await tester.enterText(nameField, 'Aarav');
  await tester.pump(const Duration(milliseconds: 150));
  await tester.ensureVisible(find.text('In Class 11–12'));
  await tester.pump(const Duration(milliseconds: 100));
  await tester.tap(find.text('In Class 11–12'));
  await tester.pump(const Duration(milliseconds: 100));
  await tester.ensureVisible(find.text('Start'));
  await tester.pump(const Duration(milliseconds: 100));
  await tester.tap(find.text('Start'));
  await untilFound(tester, find.text('Hello, Aarav'));
  await settle(tester);
}

void main() {
  // Widget tests me bundled fonts apne aap load NAHI hote (Ahem/tofu
  // chalta hai) — असली नाप ke liye fonts haath se load karo.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final nunito = FontLoader('Nunito')
      ..addFont(rootBundle.load('assets/fonts/Nunito-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Nunito-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Nunito-Bold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Nunito-ExtraBold.ttf'));
    await nunito.load();
    final deva = FontLoader('NotoSansDevanagari')
      ..addFont(rootBundle.load('assets/fonts/NotoSansDevanagari-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/NotoSansDevanagari-Bold.ttf'));
    await deva.load();
    final noto = FontLoader('NotoSans')
      ..addFont(rootBundle.load('assets/fonts/NotoSans-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/NotoSans-Bold.ttf'));
    await noto.load();
  });

  test('v0.6.0 design tokens — slate text, grey rim, Nunito', () {
    expect(AppColors.ink, const Color(0xFF5A6D7E));
    expect(AppColors.rim, const Color(0xFF93A7B6));
    expect(AppColors.cardBorder, const Color(0xFF93A7B6));
    expect(AppColors.softShadow, const Color(0x2E4A6882));
    final theme = buildRaastaTheme(dark: false);
    expect(theme.textTheme.bodyLarge?.fontFamily, 'Nunito');
    expect(theme.textTheme.headlineMedium?.fontFamily, 'Nunito');
    expect(theme.textTheme.bodyLarge?.color, AppColors.ink);
    expect(theme.textTheme.bodyLarge?.fontSize, 17);
    expect(theme.textTheme.bodyLarge?.height, 1.65);
    final cardShape = theme.cardTheme.shape as RoundedRectangleBorder;
    expect(cardShape.side.color, AppColors.rim);
    expect(cardShape.side.width, 2);
  });

  testWidgets('Home: upar ke teen hisse har aakar par aadhi screen se kam',
      (tester) async {
    for (final size in [
      const Size(360, 640),
      const Size(411, 800),
      const Size(600, 960),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      await toHome(tester);
      expect(tester.takeException(), isNull,
          reason: '$size par Home khulne me error/overflow');

      // Teen hisse: header (upar 0 se) → search → compare card ka neeche.
      final compareCard = find.ancestor(
        of: find.text('Compare two fields'),
        matching: find.byType(WaterCard),
      );
      expect(compareCard, findsOneWidget);
      final bottom = tester.getRect(compareCard).bottom;
      expect(bottom, lessThanOrEqualTo(size.height * 0.5),
          reason: '$size par teen hisse ${bottom.toStringAsFixed(0)}dp = '
              '${(bottom / size.height * 100).toStringAsFixed(1)}% screen ke '
              '— aadhi se zyada hai');

      // Search pill kata nahi, poora dikh raha hai.
      final searchRect = tester.getRect(find.byType(LiquidSearchBar));
      expect(searchRect.right, lessThanOrEqualTo(size.width));
      expect(searchRect.left, greaterThanOrEqualTo(0));

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() async {
        await Future.delayed(const Duration(milliseconds: 300));
      });
    }
    addTearDown(tester.view.reset);
  });

  // NOTE: Har file me sirf EK app-pump karne wala testWidgets rakho —
  // ek hi file ke doosre testWidgets me asset-channel ka catalog
  // future atakta hai (test-environment ki seema). Isi liye saari
  // screens ka tour apni alag files me hai: tour_360_test.dart aur
  // tour_600_test.dart.
}
