import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/catalog.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/core/data/roadmap_repository.dart';

void main() {
  late FieldCatalog catalog;
  late RoadmapGraph graph;

  setUpAll(() {
    final rawCat = File('assets/data/field_catalog.json').readAsStringSync();
    catalog =
        FieldCatalog.fromJson((jsonDecode(rawCat) as Map).cast<String, dynamic>());
    final rawSeed = File('assets/data/roadmap_data.json').readAsStringSync();
    graph = RoadmapGraph(
        SeedData.fromJson((jsonDecode(rawSeed) as Map).cast<String, dynamic>()));
  });

  test('catalog me 250 fields aur 10 categories hain', () {
    expect(catalog.fields.length, 250);
    expect(catalog.categories.length, 10);
  });

  test('27 fields ke roadmap taiyaar hain, sabke path node asal me hain', () {
    expect(catalog.readyCount, 27);
    for (final f in catalog.fields.where((f) => f.ready)) {
      final node = graph.node(f.pathId!);
      expect(node, isNotNull, reason: '${f.id} ka path ${f.pathId} gayab');
      expect(graph.isPathNode(node!), isTrue,
          reason: '${f.pathId} ke kadam nahi hain');
      expect(graph.stepsOf(f.pathId!).length, greaterThanOrEqualTo(3),
          reason: '${f.pathId} ke kadam kam hain');
    }
  });

  test('taiyaar nahi fields par pathId nahi (jhootha roadmap nahi)', () {
    final notReady = catalog.fields.where((f) => !f.ready);
    expect(notReady.length, 223);
    expect(notReady.every((f) => f.pathId == null), isTrue);
  });

  test('har field ka English one-line maujood hai', () {
    for (final f in catalog.fields) {
      expect(f.oneLineEn, isNotNull, reason: f.id);
      expect(f.oneLineEn!.trim(), isNotEmpty, reason: f.id);
    }
  });

  test('search: English, Hindi dono se field milta hai', () {
    expect(catalog.search('Pilot').map((f) => f.id), contains('av.pilot'));
    expect(catalog.search('Doctor').map((f) => f.id), contains('med.mbbs'));
    expect(catalog.search('चार्टर्ड').map((f) => f.id), contains('com.ca'));
    expect(catalog.search('welder').map((f) => f.id), contains('iti.welder'));
    expect(catalog.search('').length, 250);
    expect(catalog.search('zzzz'), isEmpty);
  });
}
