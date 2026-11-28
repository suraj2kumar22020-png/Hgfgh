import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/core/data/roadmap_repository.dart';

void main() {
  late SeedData seed;
  late RoadmapGraph graph;

  setUpAll(() {
    final raw = File('assets/data/roadmap_data.json').readAsStringSync();
    seed = SeedData.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
    graph = RoadmapGraph(seed);
  });

  test('merged data me 1614 nodes hain (saare 250 fields ke roadmap)', () {
    expect(graph.totalCount, 1614);
  });

  test('5 jad-darwaze dikhte hain', () {
    expect(graph.rootDoors.map((n) => n.id),
        ['after10', 'after12', 'after_grad', 'no_degree', 'govt_jobs']);
  });

  test('verified-niyam: draft nodes kabhi nahi dikhte (after10 = 8 bacche)',
      () {
    final kids = graph.visibleChildrenOf('after10').map((n) => n.id).toList();
    expect(kids.length, 8);
    expect(kids, isNot(contains('a10.paramedical')));
    expect(kids, isNot(contains('a10.sports')));
    // par graph me hain (data gayab nahi, sirf chhupa hai)
    expect(graph.node('a10.paramedical')?.status, NodeStatus.draft);
  });

  test('building node badge ke saath dikhta hai', () {
    // path.bba_mba batch-02 se live ho gaya; path.law ab bhi building hai
    final law = graph.node('path.law');
    expect(law?.isBuilding, isTrue);
  });

  test('batch-01 upgrade: path.btech ab live poora roadmap hai', () {
    final btech = graph.node('path.btech');
    expect(btech?.status, NodeStatus.live);
    expect(graph.isPathNode(btech!), isTrue);
    expect(graph.stepsOf('path.btech').length, 5);
    expect(graph.careerOf('path.btech')?.id, 'career.btech');
  });

  test('English varnan taiyaar roadmaps par maujood hai', () {
    final btech = graph.node('path.btech');
    expect(btech?.oneLineEn, isNotNull);
    expect(btech?.descEn, isNotNull);
    for (final s in graph.stepsOf('path.ca')) {
      expect(s.durationEn, isNotNull, reason: '${s.id} ka duration_en gayab');
    }
    expect(graph.node('ca.step1')?.eligibilityNoteEn, isNotNull);
  });

  test('CA raasta end-to-end: kadam kram + antim career', () {
    expect(graph.stepsOf('path.ca').map((n) => n.id), [
      'ca.step1',
      'ca.step2',
      'ca.step3',
      'ca.step4',
      'ca.step5',
      'ca.step6',
    ]);
    expect(graph.careerOf('path.ca')?.id, 'career.ca');
  });

  test('root se career.ca tak ka rasta (breadcrumb)', () {
    expect(graph.pathFromRoot('career.ca').map((n) => n.id),
        ['root', 'after10', 'a10.commerce', 'path.ca', 'career.ca']);
  });

  test('rajya-sensitive node par chetaavni flag hai', () {
    expect(graph.node('a10.diploma')?.stateSensitive, isTrue);
    expect(graph.node('a10.commerce')?.stateSensitive, isFalse);
  });

  test('data model me salary naam ka koi field nahi', () {
    final raw = File('assets/data/roadmap_data.json').readAsStringSync();
    final decoded = (jsonDecode(raw) as Map).cast<String, dynamic>();
    for (final n in decoded['nodes'] as List) {
      expect((n as Map).keys, isNot(contains('salary')));
      expect(n.keys, isNot(contains('salary_range')));
    }
  });

  test('fraud patterns bhare hue hain (laal jhande)', () {
    expect(seed.fraudPatterns.length, 4);
  });
}
