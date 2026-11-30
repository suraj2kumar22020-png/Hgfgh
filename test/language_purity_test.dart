import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/app.dart';
import 'package:raasta/core/data/app_database.dart';
import 'package:raasta/core/providers.dart';

/// Bhasha-niyam ki pakki jaanch (user ka sthayi order):
/// English mode me kahin bhi Hindi nahi — na Devanagari, na galat
/// field se utha Hindi text. Do hisse:
///  1) Data: har node/field ke *_en fields me Devanagari akshar na ho
///     aur jahan _hi hai wahan _en khaali na ho (warna screen fallback
///     se Hindi utha legi — 'आधार कार्ड तैयार करो' wali galti yahi thi).
///  2) Screens: English mode me Home + Aaj par dikhne wale kisi bhi
///     Text me Devanagari na ho.
final _devanagari = RegExp(r'[\u0900-\u097F]');

void _scanEnFields(dynamic value, String path, List<String> bad) {
  if (value is Map) {
    value.forEach((k, v) {
      if (k is String && k.endsWith('_en')) {
        if (v is String && _devanagari.hasMatch(v)) {
          bad.add(
              '$path/$k me Devanagari: ${v.substring(0, v.length > 40 ? 40 : v.length)}');
        }
        if (v is List) {
          for (var i = 0; i < v.length; i++) {
            final s = v[i];
            if (s is String && _devanagari.hasMatch(s)) {
              bad.add('$path/$k[$i] me Devanagari');
            }
          }
        }
      }
      _scanEnFields(v, '$path/$k', bad);
    });
  } else if (value is List) {
    for (var i = 0; i < value.length; i++) {
      _scanEnFields(value[i], '$path[$i]', bad);
    }
  }
}

void main() {
  test('data: kisi bhi *_en field me Devanagari nahi, _en khaali nahi', () {
    final bad = <String>[];
    for (final file in [
      'assets/data/roadmap_data.json',
      'assets/data/field_catalog.json',
    ]) {
      final raw = File(file).readAsStringSync();
      final json = jsonDecode(raw);
      _scanEnFields(json, file, bad);
      // _hi bhara ho to _en bhi bhara ho (nodes ke liye)
      if (json is Map && json['nodes'] is List) {
        for (final n in json['nodes'] as List) {
          if (n is! Map) continue;
          n.forEach((k, v) {
            if (k is String &&
                k.endsWith('_hi') &&
                v is String &&
                v.trim().isNotEmpty) {
              final enKey = '${k.substring(0, k.length - 3)}_en';
              final ev = n[enKey];
              if (ev is! String || ev.trim().isEmpty) {
                bad.add('${n['id']}: $k hai par $enKey khaali');
              }
            }
          });
        }
      }
    }
    expect(bad, isEmpty, reason: bad.take(20).join('\n'));
  });

  testWidgets('screens: English mode me Home + Aaj par Devanagari nahi',
      (tester) async {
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

    Future<void> untilFound(Finder f) async {
      for (var i = 0; i < 50; i++) {
        if (f.evaluate().isNotEmpty) return;
        await tester.runAsync(() async {
          await Future.delayed(const Duration(milliseconds: 120));
        });
        await tester.pump(const Duration(milliseconds: 60));
      }
    }

    List<String> visibleTexts() => tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data ?? '')
        .where((s) => s.isNotEmpty)
        .toList();

    // Bhasha: English
    await untilFound(find.text('English'));
    await tester.tap(find.text('English'));
    await untilFound(find.text('Welcome!'));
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

    // Home — English
    await untilFound(find.textContaining('Search any field'));
    await untilFound(find.textContaining('B.Tech'));
    await tester.pump(const Duration(milliseconds: 300));
    final homeBad =
        visibleTexts().where((s) => _devanagari.hasMatch(s)).toList();
    expect(homeBad, isEmpty, reason: 'Home (EN) par Hindi: $homeBad');
    expect(find.text("Today's Step"), findsNothing); // Home par kadam card nahi

    // Aaj tab — English
    await tester.tap(find.byIcon(Icons.calendar_month_rounded),
        warnIfMissed: false);
    await untilFound(find.text("Today's Step"));
    await tester.pump(const Duration(milliseconds: 300));
    final aajBad =
        visibleTexts().where((s) => _devanagari.hasMatch(s)).toList();
    expect(aajBad, isEmpty, reason: 'Aaj (EN) par Hindi: $aajBad');
    expect(find.text("Today's Step"), findsOneWidget);
    expect(find.text('Get your Aadhaar Card ready'), findsOneWidget);
  });
}
