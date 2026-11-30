import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/backup.dart';
import 'package:raasta/core/data/app_database.dart';
import 'package:raasta/core/data/catalog.dart';
import 'package:raasta/core/data/compare.dart';
import 'package:raasta/core/data/extras.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/core/data/progress.dart';
import 'package:raasta/core/data/roadmap_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Progress hisaab (Feature 4)', () {
    test('sirf is mahine ke kadam gine jate hain', () {
      final now = DateTime(2026, 11, 28);
      final mp = computeMonthly(
        doneAtByNode: {
          'a': DateTime(2026, 11, 2).millisecondsSinceEpoch,
          'b': DateTime(2026, 10, 31).millisecondsSinceEpoch,
          'c': DateTime(2026, 11, 28).millisecondsSinceEpoch,
          'd': null,
        },
        now: now,
        goalStepIds: const ['a', 'b', 'c', 'x'],
        doneSteps: const {'a', 'b', 'c'},
      );
      expect(mp.stepsThisMonth, 2);
      expect(mp.stepIdsThisMonth, containsAll(['a', 'c']));
      expect(mp.goalDone, 3);
      expect(mp.goalTotal, 4);
      expect(mp.goalFraction, 0.75);
    });
  });

  group('Tulna (Feature 1)', () {
    late RoadmapGraph graph;
    late FieldCatalog catalog;
    setUpAll(() {
      final raw = File('assets/data/roadmap_data.json').readAsStringSync();
      graph = RoadmapGraph(
          SeedData.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>()));
      final craw = File('assets/data/field_catalog.json').readAsStringSync();
      catalog = FieldCatalog.fromJson(
          (jsonDecode(craw) as Map).cast<String, dynamic>());
    });

    test('MBBS tulna-hisaab asal data se banta hai', () {
      final mbbs = catalog.byId('med.mbbs')!;
      final info = compareInfo(graph, mbbs, true);
      expect(info.stepsCount, greaterThan(3));
      expect(info.mainCourseTime, isNotNull);
      expect(info.mainCourseTime, contains('4.5'));
      expect(info.costBand, isNotNull);
      // difficulty data shipped data me lagbhag kahin hai hi nahi
      // (1614 nodes me sirf 1 par) — isliye yahan koi dabaa nahi;
      // jahan data nahi, wahan UI me row dikhti hi nahi.
      expect(info.jobs, isNotEmpty);
    });

    test('har ready field ka tulna-hisaab khaali nahi', () {
      for (final f in catalog.fields.where((x) => x.ready)) {
        final info = compareInfo(graph, f, true);
        expect(info.stepsCount, greaterThan(0), reason: f.id);
        final hasCourse =
            graph.stepsOf(f.pathId!).any((x) => x.type == NodeType.course);
        if (hasCourse) {
          expect(info.mainCourseTime, isNotNull, reason: f.id);
        }
      }
    });
  });

  group('ScholarshipScheme jod (Feature 2)', () {
    test('field-vishesh pehle, aam baad me', () {
      const all = [
        ScholarshipScheme(
            id: 'g1',
            name: 'G',
            providerEn: 'P',
            providerHi: 'प',
            whoEn: 'W',
            whoHi: 'क',
            tags: [],
            general: true),
        ScholarshipScheme(
            id: 'm1',
            name: 'M',
            providerEn: 'P',
            providerHi: 'प',
            whoEn: 'W',
            whoHi: 'क',
            tags: ['medical'],
            general: false),
        ScholarshipScheme(
            id: 'e1',
            name: 'E',
            providerEn: 'P',
            providerHi: 'प',
            whoEn: 'W',
            whoHi: 'क',
            tags: ['engineering'],
            general: false),
      ];
      const field = CatalogField(
          id: 'med.x',
          nameHi: 'क',
          nameEn: 'X',
          categoryEn: 'Medical & Health',
          pathId: 'path.x');
      final list = scholarshipsFor(all, field);
      expect(list.map((s) => s.id), ['m1', 'g1']);
    });
  });

  group('ScholarshipScheme + Kahani data files (Feature 2/3)', () {
    final deva = RegExp(r'[ऀ-ॿ]');

    test('scholarships.json: asal yojanaen, saaf dono bhashaen', () {
      final j =
          (jsonDecode(File('assets/data/scholarships.json').readAsStringSync())
                  as Map)
              .cast<String, dynamic>();
      final schemes = (j['schemes'] as List).cast<Map>();
      expect(schemes.length, greaterThanOrEqualTo(15));
      var generalCount = 0;
      for (final s in schemes) {
        final m = s.cast<String, dynamic>();
        for (final k in [
          'id',
          'name',
          'provider_en',
          'provider_hi',
          'who_en',
          'who_hi'
        ]) {
          expect((m[k] as String?)?.trim(), isNotEmpty,
              reason: '${m['id']}.$k khaali');
        }
        expect(deva.hasMatch(m['provider_en'] as String), isFalse,
            reason: '${m['id']}.provider_en me Devanagari');
        expect(deva.hasMatch(m['who_en'] as String), isFalse,
            reason: '${m['id']}.who_en me Devanagari');
        expect(deva.hasMatch(m['who_hi'] as String), isTrue,
            reason: '${m['id']}.who_hi Hindi nahi');
        if (m['general'] == true) generalCount++;
      }
      expect(generalCount, greaterThanOrEqualTo(5));
    });

    test('success_stories.json: asal kahaniyan, sahi field ids', () {
      final j = (jsonDecode(
                  File('assets/data/success_stories.json').readAsStringSync())
              as Map)
          .cast<String, dynamic>();
      final stories = (j['stories'] as Map).cast<String, dynamic>();
      expect(stories.length, greaterThanOrEqualTo(30));
      final craw = File('assets/data/field_catalog.json').readAsStringSync();
      final catalog = FieldCatalog.fromJson(
          (jsonDecode(craw) as Map).cast<String, dynamic>());
      for (final e in stories.entries) {
        expect(catalog.byId(e.key), isNotNull,
            reason: 'anjaan field id: ${e.key}');
        final m = (e.value as Map).cast<String, dynamic>();
        for (final k in [
          'person',
          'title_en',
          'title_hi',
          'story_en',
          'story_hi'
        ]) {
          expect((m[k] as String?)?.trim(), isNotEmpty,
              reason: '${e.key}.$k khaali');
        }
        expect(deva.hasMatch(m['story_en'] as String), isFalse,
            reason: '${e.key}.story_en me Devanagari');
        expect(deva.hasMatch(m['story_hi'] as String), isTrue,
            reason: '${e.key}.story_hi Hindi nahi');
      }
    });
  });

  group('Backup round-trip (Feature 5)', () {
    test('export -> nayi DB me import -> sab data wapas', () async {
      final db1 = AppDatabase.memory();
      final db2 = AppDatabase.memory();
      addTearDown(() async {
        await db1.close();
        await db2.close();
      });
      await db1.setSetting('app_language', 'en');
      await db1.setSetting('my_goal_field', 'med.mbbs');
      await db1.setSetting('daily_tasks', '[{"t":"x"}]');
      final svc1 = BackupService(db1);
      final data = await svc1.exportData();
      // data_version backup me nahi hona chahiye
      expect((data['settings'] as Map).containsKey('data_version'), isFalse);

      final tmp = File(
          '${Directory.systemTemp.path}/raasta_backup_test_${DateTime.now().millisecondsSinceEpoch}.json');
      addTearDown(() => tmp.deleteSync());
      tmp.writeAsStringSync(jsonEncode(data));
      final ok = await BackupService(db2).importFromFile(tmp);
      expect(ok, isTrue);
      expect(await db2.getSetting('app_language'), 'en');
      expect(await db2.getSetting('my_goal_field'), 'med.mbbs');
      expect(await db2.getSetting('daily_tasks'), '[{"t":"x"}]');

      // galat file par false, data surakshit
      tmp.writeAsStringSync('{"app":"other"}');
      expect(await BackupService(db2).importFromFile(tmp), isFalse);
      expect(await db2.getSetting('app_language'), 'en');
    });
  });
}
