/// Raasta node model — v4 Antim §11.1 ka schema.
/// Salary aur pakki fees is model me hain hi nahi (v4 ka pakka niyam).
enum NodeType { choice, course, step, exam, career }

enum NodeStatus { draft, review, live, building, deprecated }

NodeType _typeFrom(String? s) => NodeType.values.firstWhere(
      (e) => e.name == s,
      orElse: () => NodeType.choice,
    );

NodeStatus _statusFrom(String? s) => NodeStatus.values.firstWhere(
      (e) => e.name == s,
      orElse: () => NodeStatus.draft,
    );

class SourceRef {
  final String publisher;
  final String url;
  const SourceRef({required this.publisher, required this.url});
  factory SourceRef.fromJson(Map<String, dynamic> j) => SourceRef(
        publisher: j['publisher'] as String? ?? '',
        url: j['url'] as String? ?? '',
      );
}

class RoadmapNode {
  final String id;
  final NodeType type;
  final String? nameHi;
  final String? nameEn;
  final String? oneLineHi;
  final String? oneLineEn;
  final String? descHi;
  final String? descEn;
  final String? duration;
  final String? durationEn;

  /// Structured eligibility; seed me {'note_hi': '...'} roop me aata hai.
  final Map<String, dynamic>? eligibility;
  final String? entryMode; // no-entrance / entrance / merit
  final bool stateSensitive;
  final List<String> states;
  final List<String> examIds;
  final String? examNoteHi;
  final String? examNoteEn;
  final String? costBand; // low / medium / high
  final bool lowCost;
  final String? timeToJob;
  final String? timeToJobEn;
  final String? cityMove;
  final String? hostelNoteHi;
  final String? hostelNoteEn;
  final int? difficulty; // 1-5
  final String? difficultyReasonHi;
  final String? difficultyReasonEn;
  final List<String> children;
  final List<String> altDoors;
  final List<String> lateral;
  final List<String>? jobsHi;
  final List<String>? jobsEn;
  final String? aDayHi;
  final String? aDayEn;
  final List<String>? growthHi;
  final List<String>? growthEn;
  final List<dynamic> faqStudent;
  final List<dynamic> faqFamily;
  final List<String> mythsHi;
  final List<String> mythsEn;
  final List<SourceRef> sources;
  final String? sourceNote;
  final String? verifiedOn;
  final String? verifiedBy;
  final String? validUntil;
  final NodeStatus status;
  final String? statusNote;
  final String? replacedBy;

  const RoadmapNode({
    required this.id,
    required this.type,
    this.nameHi,
    this.nameEn,
    this.oneLineHi,
    this.oneLineEn,
    this.descHi,
    this.descEn,
    this.duration,
    this.durationEn,
    this.eligibility,
    this.entryMode,
    required this.stateSensitive,
    this.states = const [],
    this.examIds = const [],
    this.examNoteHi,
    this.examNoteEn,
    this.costBand,
    this.lowCost = false,
    this.timeToJob,
    this.timeToJobEn,
    this.cityMove,
    this.hostelNoteHi,
    this.hostelNoteEn,
    this.difficulty,
    this.difficultyReasonHi,
    this.difficultyReasonEn,
    this.children = const [],
    this.altDoors = const [],
    this.lateral = const [],
    this.jobsHi,
    this.jobsEn,
    this.aDayHi,
    this.aDayEn,
    this.growthHi,
    this.growthEn,
    this.faqStudent = const [],
    this.faqFamily = const [],
    this.mythsHi = const [],
    this.mythsEn = const [],
    this.sources = const [],
    this.sourceNote,
    this.verifiedOn,
    this.verifiedBy,
    this.validUntil,
    required this.status,
    this.statusNote,
    this.replacedBy,
  });

  /// App me dikhega ya nahi — v4 ka niyam: sirf 'live' seedha dikhe,
  /// 'building' badge ke saath dikhe, baaki (draft/review/deprecated) kabhi nahi.
  bool get isVisible =>
      status == NodeStatus.live || status == NodeStatus.building;
  bool get isBuilding => status == NodeStatus.building;

  String? get eligibilityNoteHi => eligibility?['note_hi'] as String?;
  String? get eligibilityNoteEn => eligibility?['note_en'] as String?;

  factory RoadmapNode.fromJson(Map<String, dynamic> j) {
    List<String> ls(String k) =>
        (j[k] as List?)?.map((e) => e.toString()).toList() ?? const [];
    return RoadmapNode(
      id: j['id'] as String,
      type: _typeFrom(j['type'] as String?),
      nameHi: j['name_hi'] as String?,
      nameEn: j['name_en'] as String?,
      oneLineHi: j['one_line_hi'] as String?,
      oneLineEn: j['one_line_en'] as String?,
      descHi: j['desc_hi'] as String?,
      descEn: j['desc_en'] as String?,
      duration: j['duration'] as String?,
      durationEn: j['duration_en'] as String?,
      eligibility: (j['eligibility'] as Map?)?.cast<String, dynamic>(),
      entryMode: j['entry_mode'] as String?,
      stateSensitive: j['state_sensitive'] as bool? ?? false,
      states: ls('states'),
      examIds: ls('exam_ids'),
      examNoteHi: j['exam_note_hi'] as String?,
      examNoteEn: j['exam_note_en'] as String?,
      costBand: j['cost_band'] as String?,
      lowCost: j['low_cost'] as bool? ?? false,
      timeToJob: j['time_to_job'] as String?,
      timeToJobEn: j['time_to_job_en'] as String?,
      cityMove: j['city_move'] as String?,
      hostelNoteHi: j['hostel_note_hi'] as String?,
      hostelNoteEn: j['hostel_note_en'] as String?,
      difficulty: j['difficulty'] as int?,
      difficultyReasonHi: j['difficulty_reason_hi'] as String?,
      difficultyReasonEn: j['difficulty_reason_en'] as String?,
      children: ls('children'),
      altDoors: ls('alt_doors'),
      lateral: ls('lateral'),
      jobsHi: (j['jobs_hi'] as List?)?.map((e) => e.toString()).toList(),
      jobsEn: (j['jobs_en'] as List?)?.map((e) => e.toString()).toList(),
      aDayHi: j['a_day_hi'] as String?,
      aDayEn: j['a_day_en'] as String?,
      growthHi: (j['growth_hi'] as List?)?.map((e) => e.toString()).toList(),
      growthEn: (j['growth_en'] as List?)?.map((e) => e.toString()).toList(),
      faqStudent: (j['faq_student'] as List?) ?? const [],
      faqFamily: (j['faq_family'] as List?) ?? const [],
      mythsHi: ls('myths_hi'),
      mythsEn: ls('myths_en'),
      sources: ((j['sources'] as List?) ?? const [])
          .map((e) => SourceRef.fromJson((e as Map).cast<String, dynamic>()))
          .toList(),
      sourceNote: j['source_note'] as String?,
      verifiedOn: j['verified_on'] as String?,
      verifiedBy: j['verified_by'] as String?,
      validUntil: j['valid_until'] as String?,
      status: _statusFrom(j['status'] as String?),
      statusNote: j['status_note'] as String?,
      replacedBy: j['replaced_by'] as String?,
    );
  }
}

/// Bundle JSON ka poora roop (§11.2 ki tables sahit).
class SeedData {
  final int dataVersion;
  final List<RoadmapNode> nodes;
  final List<dynamic> examCalendar;
  final List<dynamic> scholarships;
  final List<dynamic> glossary;
  final List<dynamic> fraudPatterns;
  final List<dynamic> fieldOfWeek;
  final List<dynamic> stories;

  const SeedData({
    required this.dataVersion,
    required this.nodes,
    this.examCalendar = const [],
    this.scholarships = const [],
    this.glossary = const [],
    this.fraudPatterns = const [],
    this.fieldOfWeek = const [],
    this.stories = const [],
  });

  factory SeedData.fromJson(Map<String, dynamic> j) => SeedData(
        dataVersion: j['data_version'] as int? ?? 1,
        nodes: ((j['nodes'] as List?) ?? const [])
            .map((e) => RoadmapNode.fromJson((e as Map).cast<String, dynamic>()))
            .toList(),
        examCalendar: (j['exam_calendar'] as List?) ?? const [],
        scholarships: (j['scholarships'] as List?) ?? const [],
        glossary: (j['glossary'] as List?) ?? const [],
        fraudPatterns: (j['fraud_patterns'] as List?) ?? const [],
        fieldOfWeek: (j['field_of_week'] as List?) ?? const [],
        stories: (j['stories'] as List?) ?? const [],
      );
}
