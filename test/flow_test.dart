import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/app.dart';
import 'package:raasta/core/data/app_database.dart';
import 'package:raasta/core/providers.dart';
import 'package:raasta/features/home/home_screen.dart';

/// Poora asal flow khud chala kar jaanch:
/// bhasha (English) → Welcome (naam+class) → Home → search "Pilot"
/// → roadmap → goal select → Home par goal card → Me se Hindi badalna.
/// Asset/DB futures ke liye runAsync wala intezaar (nakli ghadi me
/// sirf pump karne se asal I/O pura nahi hota).
Future<void> untilFound(WidgetTester tester, Finder f,
    {int tries = 50}) async {
  for (var i = 0; i < tries; i++) {
    if (f.evaluate().isNotEmpty) return;
    await tester.runAsync(
        () async { await Future.delayed(const Duration(milliseconds: 120)); });
    await tester.pump(const Duration(milliseconds: 60));
  }
}

void main() {
  testWidgets('asar flow: language → welcome → search → roadmap → goal',
      (tester) async {
    // Lamba phone viewport — Welcome ke saare controls ek saath dikhen.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final db = AppDatabase.memory();
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const RaastaApp(),
      ),
    );

    // 1) Sabse pehli screen: bhasha
    await untilFound(tester, find.text('English'));
    expect(find.text('हिन्दी'), findsWidgets);
    expect(find.text('English'), findsWidgets);

    await tester.tap(find.text('English'));
    // 2) Welcome — naam + class, koi email/password nahi
    await untilFound(tester, find.text('Welcome!'));
    expect(find.text('Welcome!'), findsOneWidget);
    expect(find.text('Your name'), findsOneWidget);
    expect(find.text('Your class'), findsOneWidget);
    expect(find.textContaining('Password'), findsNothing);
    expect(find.textContaining('Email'), findsNothing);

    final nameField = find.byType(TextField).first;
    await tester.ensureVisible(nameField);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(nameField);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.enterText(nameField, 'Aarav');
    await tester.pump(const Duration(milliseconds: 150));
    expect(find.text('Aarav'), findsOneWidget);
    await tester.ensureVisible(find.text('In Class 11–12'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('In Class 11–12'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.ensureVisible(find.text('Start'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Start'));

    // 3) Home — English me search pill + namaskar
    await untilFound(tester, find.textContaining('Search any field'));
    expect(find.textContaining('Search any field'), findsOneWidget);
    expect(find.text('Hello, Aarav'), findsOneWidget);

    // Catalog grid load hone do (pehla card = B.Tech)
    await untilFound(tester, find.textContaining('B.Tech'));
    expect(find.textContaining('B.Tech'), findsWidgets);

    // 4) Search: Pilot likhne par field ke naam wala button
    // (field Home ke andar wala hi — Welcome wala nahi)
    final searchFinder = find.descendant(
        of: find.byType(HomeScreen), matching: find.byType(TextField));
    await tester.enterText(searchFinder, 'Pilot');
    await tester.pump(const Duration(milliseconds: 200));
    await untilFound(tester, find.text('Commercial Pilot (CPL)'));
    expect(find.text('Commercial Pilot (CPL)'), findsOneWidget);

    // 5) Ek click → poora roadmap (photo header + goal button + shuruaat)
    await tester.tap(find.text('Commercial Pilot (CPL)'));
    await untilFound(tester, find.text('✓ This is my goal'));
    expect(find.text('✓ This is my goal'), findsOneWidget);
    expect(find.text('GOAL'), findsOneWidget);
    expect(find.text('Start here'), findsOneWidget);

    // 6) Goal select → haal badla
    await tester.tap(find.text('✓ This is my goal'));
    await untilFound(tester, find.text('This is your goal ✓'));
    expect(find.text('This is your goal ✓'), findsOneWidget);
    expect(find.text('Remove goal'), findsOneWidget);

    // 7) Wapas Home — goal card dikhe
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await untilFound(tester, find.text('My Goal'));
    expect(find.text('My Goal'), findsOneWidget);
    expect(find.text('Commercial Pilot (CPL)'), findsWidgets);

    // 8) Me tab se Hindi — poora app Hindi ho jaye
    // (pehle Home nav par ek tap — search field ka focus chhodne ke liye,
    //  warna pehla tap wahi kha jaata hai)
    final homeNav = find.ancestor(
        of: find.text('Home'), matching: find.byType(InkWell));
    await tester.tap(homeNav.first, warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byIcon(Icons.person_rounded),
        warnIfMissed: false);
    await untilFound(tester, find.text('Language'), tries: 25);
    expect(find.text('Language'), findsOneWidget);
    await tester.tap(find.text('हिन्दी').last);
    await untilFound(tester, find.text('मेरा गोल'));
    expect(find.text('मेरा गोल'), findsOneWidget);
    expect(find.text('भाषा'), findsOneWidget);
  });
}
