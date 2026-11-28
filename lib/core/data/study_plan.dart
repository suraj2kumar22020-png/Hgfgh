import 'catalog.dart';
import 'node.dart';
import 'node_text.dart';
import 'roadmap_repository.dart';

/// Padhai Plan — har field ke roadmap kadamo se juda adhyayan vivaran:
/// kya padhna hai, roz kitni der, kaun si kitabein.
/// NIYAM (imandari): kitab ka naam sirf tab jab woh asal aur maanak ho
/// (NCERT, HC Verma, Laxmikanth jaisi jaani-maani). Jahan pakki jankari
/// nahi, wahan naam ghada nahi gaya — "aam salah" chinh ke saath
/// disha-nirdesh diya gaya hai.

class BookRef {
  final String nameHi;
  final String nameEn;
  final String noteHi;
  final String noteEn;

  /// true = asal maanak kitab; false = aam salah (naam nahi, disha).
  final bool standard;
  const BookRef(String name,
      {required this.noteHi, required this.noteEn, required this.standard})
      : nameHi = name,
        nameEn = name;
  const BookRef.bi(this.nameHi, this.nameEn,
      {required this.noteHi, required this.noteEn, required this.standard});

  String name(bool en) => en ? nameEn : nameHi;
}

class StepStudy {
  final String stepId;
  final String stepNameHi;
  final String stepNameEn;
  final String focusHi;
  final String focusEn;
  final String dailyHi;
  final String dailyEn;
  final List<BookRef> books;
  const StepStudy({
    required this.stepId,
    required this.stepNameHi,
    required this.stepNameEn,
    required this.focusHi,
    required this.focusEn,
    required this.dailyHi,
    required this.dailyEn,
    required this.books,
  });
}

class FieldStudyPlan {
  final List<BookRef> coreBooks;
  final List<StepStudy> steps;
  final String tipHi;
  final String tipEn;
  const FieldStudyPlan(
      {required this.coreBooks,
      required this.steps,
      required this.tipHi,
      required this.tipEn});
}

const _tipHi =
    'Yaad rakhne ka tareeka: jo aaj padha, use 7 din, 14 din aur 30 din par '
    'phir dohrao. Padhai ke baad 10 minute bina kitab ke yaad karke likho — '
    'yahi asal test hai.';
const _tipEn =
    'How to make it stick: revise today\'s study after 7, 14 and 30 days. '
    'After studying, close the book and write what you remember for 10 '
    'minutes — that is the real test.';

BookRef _ncert(List<String> subjects) => BookRef(
      'NCERT — ${subjects.join(', ')}',
      noteHi: 'कक्षा की maanak kitabein — pehle yahi poori karo',
      noteEn: 'The standard class textbooks — finish these first',
      standard: true,
    );

BookRef _general(String hi, String en) => BookRef.bi(hi, en,
    noteHi: 'आम सलाह — सही disha ke liye, koi ghada hua naam nahi',
    noteEn: 'General advice — direction only, no invented names',
    standard: false);

/// Category ke hisaab se school-star ki NCERT vishay soochi.
List<String> _ncertSubjects(String categoryEn) {
  switch (categoryEn) {
    case 'Medical':
      return ['Biology', 'Chemistry', 'Physics'];
    case 'Engineering':
    case 'Science':
      return ['Physics', 'Chemistry', 'Maths'];
    case 'Commerce':
      return ['Accountancy', 'Business Studies', 'Economics'];
    case 'Arts':
      return ['History', 'Political Science', 'Geography'];
    case 'Defence/Govt':
      return ['History', 'Geography', 'Political Science', 'Economics'];
    default:
      return const [];
  }
}

bool _has(String text, List<String> keys) =>
    keys.any((k) => text.toLowerCase().contains(k.toLowerCase()));

/// Ek kadam ke liye adhyayan vivaran.
StepStudy _stepStudy(RoadmapNode step, bool en, String categoryEn) {
  final name = '${step.nameEn ?? ''} ${step.nameHi ?? ''}';
  final oneLine = nodeOneLine(step, true) ?? nodeOneLine(step, false) ?? '';
  var focusHi =
      'Is kadam ka vishay dhyaan se samjho: ${nodeName(step, false)}. Avadharna saaf karke apne shabdon me notes banao.';
  var focusEn =
      'Understand this step well: ${nodeName(step, true)}. Clear the concepts and make notes in your own words.';
  if (oneLine.isNotEmpty) {
    focusHi = oneLine;
    focusEn = oneLine;
  }
  var dailyHi = 'रोज़ 1–2 घंटे';
  var dailyEn = '1–2 hours daily';
  var books = <BookRef>[];

  final subjects = _ncertSubjects(categoryEn);

  if (_has(name, ['NEET'])) {
    dailyHi = 'रोज़ 3–4 घंटे';
    dailyEn = '3–4 hours daily';
    focusHi =
        'NEET ka aadhaar NCERT Biology hai — ek-ek line. Saath me pichle saalon ke prashn aur roz 50–100 MCQ ka abhyaas.';
    focusEn =
        'NEET rests on NCERT Biology — line by line. Add previous-year questions and 50–100 MCQs daily.';
    books = [
      _ncert(const ['Biology', 'Chemistry', 'Physics']),
      const BookRef('MTG NCERT at Your Fingertips — Biology',
          noteHi: 'NCERT ki har line se bane prashnon ke liye maanak abhyaas kitab',
          noteEn: 'Standard practice book built from every NCERT line',
          standard: true),
    ];
  } else if (_has(name, ['JEE', 'IIT'])) {
    dailyHi = 'रोज़ 3–4 घंटे';
    dailyEn = '3–4 hours daily';
    focusHi =
        'Pehle NCERT se avadharna, phir kathin prashn. Physics me sootra nahi, samajh — har chapter ke baad pichle saal ke prashn.';
    focusEn =
        'Concepts from NCERT first, then hard problems. In Physics chase understanding, not formulas — previous-year questions after every chapter.';
    books = [
      _ncert(const ['Physics', 'Chemistry', 'Maths']),
      const BookRef('HC Verma — Concepts of Physics (Vol. 1–2)',
          noteHi: 'Physics ki samajh ke liye sabse maanak kitab',
          noteEn: 'The standard book for real Physics understanding',
          standard: true),
      const BookRef('RD Sharma — Mathematics',
          noteHi: 'Maths ke abhyaas ke liye maanak kitab',
          noteEn: 'Standard practice book for Maths',
          standard: true),
    ];
  } else if (_has(name, ['UPSC', 'IAS', 'Civil Services', 'सिविल सेवा'])) {
    dailyHi = 'रोज़ 3–4 घंटे';
    dailyEn = '3–4 hours daily';
    focusHi =
        'NCERT (कक्षा 6–12) se neev, phir maanak kitabein. Roz akhbaar aur pichle saal ke prashn — uttar likhne ka abhyaas hafte me 3 din.';
    focusEn =
        'Base from NCERT (Class 6–12), then standard books. Daily newspaper and previous-year questions — answer-writing practice 3 days a week.';
    books = [
      _ncert(const ['History', 'Geography', 'Political Science', 'Economics']),
      const BookRef('M. Laxmikanth — Indian Polity',
          noteHi: 'Rajvyavastha ke liye maanak kitab',
          noteEn: 'The standard book for Indian Polity',
          standard: true),
      const BookRef("Lucent's General Knowledge",
          noteHi: 'Samanya gyaan ke liye jaani-maani kitab',
          noteEn: 'Well-known book for general knowledge',
          standard: true),
    ];
  } else if (_has(name, ['SSC', 'Bank', 'Railway', 'रेलवे', 'बैंक परीक्षा'])) {
    dailyHi = 'रोज़ 2–3 घंटे';
    dailyEn = '2–3 hours daily';
    focusHi =
        'Maths aur reasoning ki gati hi jeet hai — roz samay bandhkar abhyaas. Hafte me ek poora mock test, galtiyon ki soochi alag rakho.';
    focusEn =
        'Speed in Maths and Reasoning wins here — timed practice daily. One full mock test a week; keep a separate list of your mistakes.';
    books = [
      const BookRef('RS Aggarwal — Quantitative Aptitude',
          noteHi: 'Sarkari parikshaon ke ganit ke liye maanak kitab',
          noteEn: 'Standard book for exam Maths',
          standard: true),
      const BookRef("Lucent's General Knowledge",
          noteHi: 'Samanya gyaan ke liye jaani-maani kitab',
          noteEn: 'Well-known book for general knowledge',
          standard: true),
      _general('पिछले 5 साल के पेपर + ऑनलाइन मॉक टेस्ट',
          'Last 5 years papers + online mock tests'),
    ];
  } else if (_has(name, ['MBBS'])) {
    dailyHi = 'रोज़ 2–3 घंटे';
    dailyEn = '2–3 hours daily';
    focusHi =
        'College ki padhai gehri hoti hai — roz ke lecture usi din dohrao. Shareer-vigyaan (Physiology) ki neev mazboot rakho.';
    focusEn =
        'College study is deep — revise the day\'s lectures the same day. Keep your Physiology base strong.';
    books = [
      const BookRef('Guyton and Hall — Textbook of Medical Physiology',
          noteHi: 'MBBS Physiology ki duniya-bhar me maanak kitab',
          noteEn: 'The world-standard MBBS Physiology textbook',
          standard: true),
      _general('अपने college/university की निर्धारित किताबें और पिछले साल के प्रश्न-पत्र',
          'Your college/university prescribed books and previous-year papers'),
    ];
  } else if (_has(name, ['Class 11', 'Class 12', 'कक्षा 11', 'कक्षा 12', '11–12', 'Intermediate'])) {
    dailyHi = 'रोज़ 2 घंटे';
    dailyEn = '2 hours daily';
    focusHi =
        'Board ka saara khel NCERT se aata hai — pehle kitab poori, phir board ke pichle prashn. Har chapter ke chhote notes banao.';
    focusEn =
        'Boards come from NCERT — finish the book first, then previous board questions. Make short notes for every chapter.';
    books = [if (subjects.isNotEmpty) _ncert(subjects)];
  } else if (_has(name, ['Class 10', 'कक्षा 10', '10th', 'Matric'])) {
    dailyHi = 'रोज़ 1–2 घंटे';
    dailyEn = '1–2 hours daily';
    books = [
      _ncert(const ['Maths', 'Science', 'Social Science', 'English', 'Hindi'])
    ];
  } else if (_has(name, ['CLAT', 'Law Entrance', 'विधि प्रवेश'])) {
    dailyHi = 'रोज़ 2–3 घंटे';
    dailyEn = '2–3 hours daily';
    focusHi =
        'Padhne ki samajh (reading comprehension) aur tark (logic) par zor. Roz ek akhbaar ka sampadakiya aur pichle saal ke prashn.';
    focusEn =
        'Focus on reading comprehension and logic. One newspaper editorial and previous-year questions daily.';
    books = [
      _general('CLAT के पिछले साल के पेपर और मॉक टेस्ट (किसी भी maanak sansthan se)',
          'CLAT previous-year papers and mock tests (from any standard institute)'),
    ];
  } else if (_has(name, ['NDA', 'Defence', 'सेना', 'Agniveer', 'अग्निवीर'])) {
    dailyHi = 'रोज़ 2–3 घंटे';
    dailyEn = '2–3 hours daily';
    focusHi =
        'Ganit + samanya gyaan + sharirik taiyaari — teeno saath. Roz subah daud/vyayaam, din me padhai.';
    focusEn =
        'Maths + general knowledge + physical preparation — all three together. Morning run/exercise, study in the day.';
    books = [
      const BookRef('RS Aggarwal — Quantitative Aptitude',
          noteHi: 'Ganit ke liye maanak kitab',
          noteEn: 'Standard book for Maths',
          standard: true),
      const BookRef("Lucent's General Knowledge",
          noteHi: 'Samanya gyaan ke liye jaani-maani kitab',
          noteEn: 'Well-known book for general knowledge',
          standard: true),
    ];
  }

  if (books.isEmpty) {
    books = [
      if (subjects.isNotEmpty) _ncert(subjects),
      _general(
          'इस कदम के लिए अपने course की मानक किताब/university की निर्धारित सूची और पिछले साल के प्रश्न-पत्र सबसे भरोसेमंद रहेंगे',
          'For this step, your course standard/university-prescribed books and previous-year papers are the most reliable'),
    ];
  }

  return StepStudy(
    stepId: step.id,
    stepNameHi: nodeName(step, false),
    stepNameEn: nodeName(step, true),
    focusHi: focusHi,
    focusEn: focusEn,
    dailyHi: dailyHi,
    dailyEn: dailyEn,
    books: books,
  );
}

/// Ek field ka poora Padhai Plan.
FieldStudyPlan buildStudyPlan(
    {required CatalogField field, required RoadmapGraph graph}) {
  final steps = field.pathId != null ? graph.stepsOf(field.pathId!) : const <RoadmapNode>[];
  final stepStudies = [
    for (final s in steps) _stepStudy(s, true, field.categoryEn)
  ];
  // Maanak kitabon ki mukhya soochi (dedupe, adhiktam 6).
  final core = <BookRef>[];
  final seen = <String>{};
  for (final ss in stepStudies) {
    for (final b in ss.books) {
      if (b.standard && seen.add(b.nameEn) && core.length < 6) core.add(b);
    }
  }
  return FieldStudyPlan(
      coreBooks: core, steps: stepStudies, tipHi: _tipHi, tipEn: _tipEn);
}
