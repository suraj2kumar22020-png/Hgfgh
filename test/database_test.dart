import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/app_database.dart';
import 'package:raasta/core/data/node.dart';

void main() {
  late AppDatabase db;
  late SeedData seed;

  setUp(() async {
    db = AppDatabase.memory();
    final raw = File('assets/data/roadmap_data.json').readAsStringSync();
    seed = SeedData.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
  });

  tearDown(() async => db.close());

  test('seed import: DB se 1614 nodes wapas milte hain', () async {
    await db.importSeedIfNewer(seed);
    final nodes = await db.loadAllNodes();
    expect(nodes.length, 1614);
    final ca = nodes.firstWhere((n) => n.id == 'path.ca');
    expect(ca.children, contains('career.ca'));
    // English varnan DB round-trip me bhi bacha rahe (payload JSON)
    final btech = nodes.firstWhere((n) => n.id == 'path.btech');
    expect(btech.oneLineEn != null, isTrue);
    expect(btech.eligibilityNoteEn != null, isTrue);
    expect(ca.duration, 'lagbhag 4.5-5 saal (12th ke baad)');
  });

  test('import dobara chalane par data nahi bigadta (version jaanch)',
      () async {
    await db.importSeedIfNewer(seed);
    await db.importSeedIfNewer(seed);
    expect((await db.loadAllNodes()).length, 1614);
  });

  test('do profiles ki progress bilkul alag rehti hai', () async {
    const now = 1732665600000;
    await db.into(db.profiles).insert(ProfilesCompanion.insert(
        id: 'p1', name: 'Aarav', colorValue: 1, createdAt: now));
    await db.into(db.profiles).insert(ProfilesCompanion.insert(
        id: 'p2', name: 'Meera', colorValue: 2, createdAt: now));
    await db.into(db.stepProgress).insert(StepProgressCompanion.insert(
        profileId: 'p1', nodeId: 'ca.step1', done: const Value(true)));

    final p1Done = await (db.select(db.stepProgress)
          ..where((t) => t.profileId.equals('p1') & t.done.equals(true)))
        .get();
    final p2Done = await (db.select(db.stepProgress)
          ..where((t) => t.profileId.equals('p2') & t.done.equals(true)))
        .get();
    expect(p1Done.map((r) => r.nodeId), ['ca.step1']);
    expect(p2Done, isEmpty);
  });

  test('Plan A ek profile ka dusre ko nahi dikhta', () async {
    await db.into(db.myPaths).insert(MyPathsCompanion.insert(
        profileId: 'p1',
        slot: 'A',
        careerId: 'career.ca',
        courseId: 'path.ca',
        savedAt: 1));
    final p2 = await (db.select(db.myPaths)
          ..where((t) => t.profileId.equals('p2')))
        .get();
    expect(p2, isEmpty);
  });
}
