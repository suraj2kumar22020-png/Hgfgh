import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'node.dart';

part 'app_database.g.dart';

/// ---- Content tables (bundle/sync se bharte hain; user data kabhi nahi) ----

class Nodes extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()();
  TextColumn get nameHi => text().nullable()();
  TextColumn get nameEn => text().nullable()();
  TextColumn get oneLineHi => text().nullable()();
  TextColumn get descHi => text().nullable()();
  TextColumn get duration => text().nullable()();
  TextColumn get payloadJson => text()(); // baaki saare fields JSON me
  TextColumn get status => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Edges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fromId => text()();
  TextColumn get toId => text()();
  TextColumn get kind => text()(); // next / step / alt / lateral / upgrade
}

/// §11.2 ki baaki tables — abhi payload roop me (content pipeline inhe bharegi).
class ExamCalendar extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Scholarships extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Glossary extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class FraudPatterns extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class FieldOfWeek extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Stories extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}

/// ---- User tables (sirf phone par; content update inhe kabhi nahi chhoota) ----

class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get colorValue => integer()();
  TextColumn get stageId => text().nullable()();
  TextColumn get stateCode => text().nullable()();
  IntColumn get createdAt => integer()();
  @override
  Set<Column> get primaryKey => {id};
}

class MyPaths extends Table {
  TextColumn get profileId => text()();
  TextColumn get slot => text()(); // 'A' ya 'B'
  TextColumn get careerId => text()();
  TextColumn get courseId => text()();
  IntColumn get savedAt => integer()();
  @override
  Set<Column> get primaryKey => {profileId, slot};
}

class StepProgress extends Table {
  TextColumn get profileId => text()();
  TextColumn get nodeId => text()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
  IntColumn get doneAt => integer().nullable()();
  @override
  Set<Column> get primaryKey => {profileId, nodeId};
}

class Checkins extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get profileId => text()();
  TextColumn get answer => text()();
  IntColumn get at => integer()();
}

class QuizResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get profileId => text()();
  TextColumn get suggestedJson => text()();
  IntColumn get at => integer()();
}

class Documents extends Table {
  TextColumn get profileId => text()();
  TextColumn get docId => text()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {profileId, docId};
}

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column> get primaryKey => {key};
}

class ReportOutbox extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nodeId => text()();
  TextColumn get message => text()();
  IntColumn get createdAt => integer()();
  BoolColumn get sent => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [
  Nodes,
  Edges,
  ExamCalendar,
  Scholarships,
  Glossary,
  FraudPatterns,
  FieldOfWeek,
  Stories,
  Profiles,
  MyPaths,
  StepProgress,
  Checkins,
  QuizResults,
  Documents,
  Settings,
  ReportOutbox,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());
  AppDatabase.memory() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _open() => LazyDatabase(() async {
        final dir = await getApplicationDocumentsDirectory();
        final file = File(p.join(dir.path, 'raasta.sqlite'));
        return NativeDatabase.createInBackground(file);
      });

  Future<String?> getSetting(String key) async {
    final row = await (select(settings)..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) async {
    await into(settings).insertOnConflictUpdate(
      SettingsCompanion.insert(key: key, value: value),
    );
  }

  /// Bundle ka data DB me — sirf tab jab data_version badla ho.
  /// User tables isse kabhi nahi badalte (v4 Prompt 2 ka niyam).
  Future<void> importSeedIfNewer(SeedData seed) async {
    final current = await getSetting('data_version');
    if (current == seed.dataVersion.toString()) return;
    await transaction(() async {
      await delete(nodes).go();
      await delete(edges).go();
      await delete(examCalendar).go();
      await delete(scholarships).go();
      await delete(glossary).go();
      await delete(fraudPatterns).go();
      await delete(fieldOfWeek).go();
      await delete(stories).go();

      await batch((b) {
        for (final n in seed.nodes) {
          b.insert(
            nodes,
            NodesCompanion.insert(
              id: n.id,
              type: n.type.name,
              nameHi: Value(n.nameHi),
              nameEn: Value(n.nameEn),
              oneLineHi: Value(n.oneLineHi),
              descHi: Value(n.descHi),
              duration: Value(n.duration),
              payloadJson: jsonEncode(_nodePayload(n)),
              status: n.status.name,
            ),
          );
          for (final c in n.children) {
            b.insert(edges,
                EdgesCompanion.insert(fromId: n.id, toId: c, kind: 'next'));
          }
          for (final a in n.altDoors) {
            b.insert(edges,
                EdgesCompanion.insert(fromId: n.id, toId: a, kind: 'alt'));
          }
          for (final l in n.lateral) {
            b.insert(edges,
                EdgesCompanion.insert(fromId: n.id, toId: l, kind: 'lateral'));
          }
        }
        // baaki content tables payload roop me
        for (final r in seed.fraudPatterns) {
          final m = (r as Map).cast<String, dynamic>();
          b.insert(fraudPatterns,
              FraudPatternsCompanion.insert(id: m['id'].toString(), payloadJson: jsonEncode(m)));
        }
        for (final r in seed.examCalendar) {
          final m = (r as Map).cast<String, dynamic>();
          b.insert(examCalendar,
              ExamCalendarCompanion.insert(id: (m['exam_id'] ?? m['id']).toString(), payloadJson: jsonEncode(m)));
        }
        for (final r in seed.scholarships) {
          final m = (r as Map).cast<String, dynamic>();
          b.insert(scholarships,
              ScholarshipsCompanion.insert(id: m['id'].toString(), payloadJson: jsonEncode(m)));
        }
        for (final r in seed.glossary) {
          final m = (r as Map).cast<String, dynamic>();
          b.insert(glossary,
              GlossaryCompanion.insert(id: m['id'].toString(), payloadJson: jsonEncode(m)));
        }
        for (final r in seed.fieldOfWeek) {
          final m = (r as Map).cast<String, dynamic>();
          b.insert(fieldOfWeek,
              FieldOfWeekCompanion.insert(id: m['id'].toString(), payloadJson: jsonEncode(m)));
        }
        for (final r in seed.stories) {
          final m = (r as Map).cast<String, dynamic>();
          b.insert(stories,
              StoriesCompanion.insert(id: m['id'].toString(), payloadJson: jsonEncode(m)));
        }
      });
      await setSetting('data_version', seed.dataVersion.toString());
    });
  }

  Map<String, dynamic> _nodePayload(RoadmapNode n) => {
        'one_line_en': n.oneLineEn,
        'desc_en': n.descEn,
        'duration_en': n.durationEn,
        'eligibility': n.eligibility,
        'entry_mode': n.entryMode,
        'state_sensitive': n.stateSensitive,
        'states': n.states,
        'exam_ids': n.examIds,
        'exam_note_hi': n.examNoteHi,
        'exam_note_en': n.examNoteEn,
        'cost_band': n.costBand,
        'low_cost': n.lowCost,
        'time_to_job': n.timeToJob,
        'time_to_job_en': n.timeToJobEn,
        'city_move': n.cityMove,
        'hostel_note_hi': n.hostelNoteHi,
        'hostel_note_en': n.hostelNoteEn,
        'difficulty': n.difficulty,
        'difficulty_reason_hi': n.difficultyReasonHi,
        'difficulty_reason_en': n.difficultyReasonEn,
        'children': n.children,
        'alt_doors': n.altDoors,
        'lateral': n.lateral,
        'jobs_hi': n.jobsHi,
        'jobs_en': n.jobsEn,
        'a_day_hi': n.aDayHi,
        'a_day_en': n.aDayEn,
        'growth_hi': n.growthHi,
        'growth_en': n.growthEn,
        'faq_student': n.faqStudent,
        'faq_family': n.faqFamily,
        'myths_hi': n.mythsHi,
        'myths_en': n.mythsEn,
        'sources': n.sources.map((s) => {'publisher': s.publisher, 'url': s.url}).toList(),
        'source_note': n.sourceNote,
        'verified_on': n.verifiedOn,
        'verified_by': n.verifiedBy,
        'valid_until': n.validUntil,
        'status_note': n.statusNote,
        'replaced_by': n.replacedBy,
      };

  /// DB se saare nodes padhkar graph ke liye SeedData jaisa roop.
  Future<List<RoadmapNode>> loadAllNodes() async {
    final rows = await select(nodes).get();
    return rows.map((r) {
      final payload = (jsonDecode(r.payloadJson) as Map).cast<String, dynamic>();
      return RoadmapNode.fromJson({
        'id': r.id,
        'type': r.type,
        'name_hi': r.nameHi,
        'name_en': r.nameEn,
        'one_line_hi': r.oneLineHi,
        'desc_hi': r.descHi,
        'duration': r.duration,
        'status': r.status,
        ...payload,
      });
    }).toList();
  }
}
