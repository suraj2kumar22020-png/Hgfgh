import 'catalog.dart';
import 'node.dart';
import 'node_text.dart';
import 'roadmap_repository.dart';

/// Do fields ki tulna ke liye ek field ka hisaab — sab kuch maujooda
/// roadmap data se hi; koi number ghada nahi gaya. Jo data me nahi,
/// woh null rahega aur UI me dikhega hi nahi.
class CompareInfo {
  final CatalogField field;
  final String? mainCourseTime; // mukhya course step ki asal duration
  final String? timeToJob; // career node ka time_to_job
  final String? costBand; // low / medium / high (path node se)
  final int stepsCount;
  final int? difficulty; // 1-5 (path node se)
  final String? difficultyReason;
  final List<String> jobs;

  const CompareInfo({
    required this.field,
    required this.mainCourseTime,
    required this.timeToJob,
    required this.costBand,
    required this.stepsCount,
    required this.difficulty,
    required this.difficultyReason,
    required this.jobs,
  });
}

CompareInfo compareInfo(RoadmapGraph graph, CatalogField field, bool en) {
  final pathId = field.pathId;
  if (pathId == null) {
    return CompareInfo(
      field: field,
      mainCourseTime: null,
      timeToJob: null,
      costBand: null,
      stepsCount: 0,
      difficulty: null,
      difficultyReason: null,
      jobs: const [],
    );
  }
  final path = graph.node(pathId);
  final steps = graph.stepsOf(pathId);
  final career = graph.careerOf(pathId);

  // Mukhya course = course-type kadam jiska samay sabse lamba (saal me).
  RoadmapNode? mainCourse;
  var bestYears = -1.0;
  for (final s in steps) {
    if (s.type != NodeType.course) continue;
    final d = nodeDuration(s, true) ?? '';
    final m = RegExp(r'(\d+(?:\.\d+)?)').firstMatch(d);
    final years = m != null ? double.tryParse(m.group(1)!) ?? 0.0 : 0.0;
    if (years > bestYears) {
      bestYears = years;
      mainCourse = s;
    }
  }
  if (mainCourse == null) {
    for (final s in steps) {
      if (s.type == NodeType.course) {
        mainCourse = s;
        break;
      }
    }
  }

  // Mushkil-star: sirf asal data se — main course par ho to woh,
  // warna path ke kisi node par mila to woh; na mile to null (UI chhupayega).
  RoadmapNode? diffNode;
  if (mainCourse?.difficulty != null) diffNode = mainCourse;
  if (diffNode == null) {
    for (final s in steps) {
      if (s.difficulty != null) {
        diffNode = s;
        break;
      }
    }
  }

  return CompareInfo(
    field: field,
    mainCourseTime:
        mainCourse != null ? nodeDuration(mainCourse, en) : null,
    timeToJob: career != null ? nodeTimeToJob(career, en) : null,
    costBand: path?.costBand,
    stepsCount: steps.length,
    difficulty: diffNode?.difficulty,
    difficultyReason: diffNode == null
        ? null
        : (en
            ? (diffNode.difficultyReasonEn ?? diffNode.difficultyReasonHi)
            : (diffNode.difficultyReasonHi ?? diffNode.difficultyReasonEn)),
    jobs: career != null ? nodeJobs(career, en).take(3).toList() : const [],
  );
}
