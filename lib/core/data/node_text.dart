import 'node.dart';

/// Node ka text chuni hui bhasha me — English ho aur English varnan
/// maujood ho to wahi, warna Hindi (data ka niyam: English har taiyaar
/// roadmap ke liye joda gaya hai).
String nodeName(RoadmapNode? n, bool en, {String fallback = ''}) {
  if (n == null) return fallback;
  return en
      ? (n.nameEn ?? n.nameHi ?? fallback)
      : (n.nameHi ?? n.nameEn ?? fallback);
}

String? nodeOneLine(RoadmapNode n, bool en) =>
    en ? (n.oneLineEn ?? n.oneLineHi) : n.oneLineHi;

String? nodeDesc(RoadmapNode n, bool en) =>
    en ? (n.descEn ?? n.descHi) : n.descHi;

String? nodeDuration(RoadmapNode n, bool en) =>
    en ? (n.durationEn ?? n.duration) : n.duration;

String? nodeExamNote(RoadmapNode n, bool en) =>
    en ? (n.examNoteEn ?? n.examNoteHi) : n.examNoteHi;

String? nodeEligibility(RoadmapNode n, bool en) =>
    en ? (n.eligibilityNoteEn ?? n.eligibilityNoteHi) : n.eligibilityNoteHi;

String? nodeTimeToJob(RoadmapNode n, bool en) =>
    en ? (n.timeToJobEn ?? n.timeToJob) : n.timeToJob;

String? nodeHostelNote(RoadmapNode n, bool en) =>
    en ? (n.hostelNoteEn ?? n.hostelNoteHi) : n.hostelNoteHi;

List<String> nodeJobs(RoadmapNode n, bool en) =>
    en && (n.jobsEn?.isNotEmpty ?? false) ? n.jobsEn! : (n.jobsHi ?? const []);

String? nodeADay(RoadmapNode n, bool en) =>
    en ? (n.aDayEn ?? n.aDayHi) : n.aDayHi;

List<String> nodeGrowth(RoadmapNode n, bool en) =>
    en && (n.growthEn?.isNotEmpty ?? false) ? n.growthEn! : (n.growthHi ?? const []);

/// Career ke mithak — English ho to wahi, warna Hindi।
List<String> nodeMyths(RoadmapNode n, bool en) =>
    en && n.mythsEn.isNotEmpty ? n.mythsEn : n.mythsHi;

/// Mushkil-star ki wajah — English ho to wahi, warna Hindi।
String? nodeDifficultyReason(RoadmapNode n, bool en) =>
    en && n.difficultyReasonEn != null ? n.difficultyReasonEn : n.difficultyReasonHi;
