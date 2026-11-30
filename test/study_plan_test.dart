import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/catalog.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/core/data/roadmap_repository.dart';
import 'package:raasta/core/data/study_plan.dart';

void main() {
  late FieldCatalog catalog;
  late RoadmapGraph graph;

  setUpAll(() {
    final rawCat = File('assets/data/field_catalog.json').readAsStringSync();
    catalog = FieldCatalog.fromJson(
        (jsonDecode(rawCat) as Map).cast<String, dynamic>());
    final rawSeed = File('assets/data/roadmap_data.json').readAsStringSync();
    graph = RoadmapGraph(SeedData.fromJson(
        (jsonDecode(rawSeed) as Map).cast<String, dynamic>()));
  });

  test('har field ka Padhai Plan banta hai — har kadam ke saath', () {
    for (final f in catalog.fields) {
      final plan = buildStudyPlan(field: f, graph: graph);
      final steps = graph.stepsOf(f.pathId!);
      expect(plan.steps.length, steps.length,
          reason: '${f.id} ke kadam plan me kam hain');
      for (final ss in plan.steps) {
        expect(ss.dailyHi, isNotEmpty,
            reason: '${f.id}/${ss.stepId} samay khaali');
        expect(ss.focusHi, isNotEmpty,
            reason: '${f.id}/${ss.stepId} focus khaali');
        expect(ss.books, isNotEmpty,
            reason: '${f.id}/${ss.stepId} par koi kitab/salah nahi');
      }
      // coreBooks me sirf maanak kitabein hi aayengi.
      for (final b in plan.coreBooks) {
        expect(b.standard, isTrue,
            reason:
                '${f.id} ki core soochi me aam-salah ghus gaya: ${b.nameEn}');
      }
    }
  });

  test('MBBS: NEET kadam par NCERT + Fingertips maanak chinh ke saath', () {
    final f = catalog.byId('med.mbbs')!;
    final plan = buildStudyPlan(field: f, graph: graph);
    final allBooks = [
      for (final ss in plan.steps) ...ss.books,
      ...plan.coreBooks,
    ];
    expect(allBooks.any((b) => b.standard && b.nameEn.contains('Fingertips')),
        isTrue);
    expect(
        allBooks.any((b) => b.standard && b.nameEn.contains('NCERT')), isTrue);
  });

  test('UPSC: Laxmikanth maanak soochi me', () {
    final f = catalog.byId('gov.upsc')!;
    final plan = buildStudyPlan(field: f, graph: graph);
    expect(plan.coreBooks.any((b) => b.nameEn.contains('Laxmikanth')), isTrue);
  });

  test('Engineering: HC Verma maanak soochi me', () {
    final f = catalog.byId('eng.btech')!;
    final plan = buildStudyPlan(field: f, graph: graph);
    final allBooks = [
      for (final ss in plan.steps) ...ss.books,
      ...plan.coreBooks,
    ];
    expect(allBooks.any((b) => b.standard && b.nameEn.contains('HC Verma')),
        isTrue);
  });

  test('aam-salah wali entries par standard=false chinh pakka hai', () {
    // Kisi aise field par jahan pakki kitab jankari kam hai (design/media),
    // ghade hue naam nahi milne chahiye — salah chinh ke saath milegi.
    final f = catalog.byId('des.bdes')!;
    final plan = buildStudyPlan(field: f, graph: graph);
    for (final ss in plan.steps) {
      for (final b in ss.books) {
        if (!b.standard) {
          expect(b.noteEn, contains('General advice'),
              reason: 'aam salah par chinh saaf hona chahiye');
        }
      }
    }
  });
}
