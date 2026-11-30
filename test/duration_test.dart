import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/catalog.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/core/data/roadmap_repository.dart';

/// Har roadmap ke HAR step par saaf duration (samay) hona hi chahiye —
/// user ka pakka order. Yah test raw JSON jaanchta hai taaki koi step
/// bina samay ke (ya ek bhasha me khaali) na bache; screen par "Time:"
/// wali line nodeDuration() se aati hai jo khaali par gayab ho jaati hai.
void main() {
  late FieldCatalog catalog;
  late RoadmapGraph graph;
  late Map<String, dynamic> rawNodes;

  setUpAll(() {
    final rawCat = File('assets/data/field_catalog.json').readAsStringSync();
    catalog = FieldCatalog.fromJson(
        (jsonDecode(rawCat) as Map).cast<String, dynamic>());
    final rawSeed = File('assets/data/roadmap_data.json').readAsStringSync();
    final seedJson = (jsonDecode(rawSeed) as Map).cast<String, dynamic>();
    graph = RoadmapGraph(SeedData.fromJson(seedJson));
    rawNodes = {
      for (final n in seedJson['nodes'] as List)
        (n as Map)['id'] as String: n.cast<String, dynamic>(),
    };
  });

  test('har field ke har step par duration dono bhashaon me bhara hai', () {
    final bad = <String>[];
    for (final f in catalog.fields.where((f) => f.ready)) {
      for (final s in graph.stepsOf(f.pathId!)) {
        final raw = rawNodes[s.id];
        final de = (raw?['duration_en'] as String?)?.trim() ?? '';
        final dh = (raw?['duration'] as String?)?.trim() ?? '';
        if (de.isEmpty || dh.isEmpty) {
          bad.add('${f.id} -> ${s.id}: duration_en="$de" duration="$dh"');
        }
      }
    }
    expect(bad, isEmpty, reason: bad.take(30).join('\n'));
  });

  test('har step/course/exam node par duration khaali nahi', () {
    final bad = <String>[];
    for (final e in rawNodes.entries) {
      final t = e.value['type'] as String?;
      if (t != 'step' && t != 'course' && t != 'exam') continue;
      final de = (e.value['duration_en'] as String?)?.trim() ?? '';
      final dh = (e.value['duration'] as String?)?.trim() ?? '';
      if (de.isEmpty || dh.isEmpty) bad.add(e.key);
    }
    expect(bad, isEmpty, reason: 'duration khaali: ${bad.join(', ')}');
  });
}
