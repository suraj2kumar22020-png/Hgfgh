import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/app.dart';
import 'package:raasta/core/data/app_database.dart';
import 'package:raasta/core/providers.dart';

/// v0.6.0 responsive tour — 360×640 (chhota phone): saari mukhya
/// screens (Home, Paths, My Path, Aaj, Me, Roadmap) bina overflow ke.
/// NOTE: Ye tour apni alag file me hai kyunki ek hi file ke doosre
/// app-pump testWidgets me catalog asset future atakta hai
/// (test-environment ki seema) — style_responsive_test.dart dekho.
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

  testWidgets('Saari mukhya screens bina overflow ke — Size(360, 640)',
      (tester) async {
    const size = Size(360, 640);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await toHome(tester);
    expect(tester.takeException(), isNull, reason: 'Home overflow $size');

    await tapNav(tester, 'Paths');
    await settle(tester);
    expect(tester.takeException(), isNull, reason: 'Paths overflow $size');

    await tapNav(tester, 'My Path');
    await settle(tester);
    expect(tester.takeException(), isNull, reason: 'My Path overflow $size');

    await tapNav(tester, 'Today');
    await settle(tester);
    expect(tester.takeException(), isNull, reason: 'Aaj overflow $size');

    await tapNav(tester, 'Me');
    await settle(tester);
    expect(tester.takeException(), isNull, reason: 'Me overflow $size');

    await tapNav(tester, 'Home');
    await settle(tester);
    // Dhyaan: tree me Welcome ka naam-field bhi zinda rehta hai —
    // search field ko uske hint se pakdo, pehle TextField se nahi.
    final searchField = find.byWidgetPredicate((w) =>
        w is TextField &&
        (w.decoration?.hintText?.contains('Search') ?? false));
    expect(searchField, findsOneWidget);
    await tester.enterText(searchField, 'MBBS');
    await settle(tester);
    await untilFound(tester, find.textContaining('MBBS (Doctor)'));
    await tester.tap(find.textContaining('MBBS (Doctor)').first);
    await untilFound(tester, find.text('Padhai Plan'));
    await settle(tester);
    expect(tester.takeException(), isNull, reason: 'Roadmap overflow $size');
  });
}
