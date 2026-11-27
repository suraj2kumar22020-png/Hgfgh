import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_widgets.dart';

/// Samjhao Mode (v4 §8.1 / F13): ek path ka saada saransh, bade aksharon me,
/// maa-baap ke liye. Auto-play kram (v4 §8.1 se tay):
/// रास्ता → समय → ख़र्चा → सुरक्षा → नौकरी → तारीख़ → Plan B.
/// (Awaaz/TTS is kadam me nahi juda — screen padhkar sunane layak bani hai;
///  TTS wiring agla kadam hai, report me spasht hai.)
class SamjhaoScreen extends ConsumerWidget {
  final String careerId;
  final String? fromCourseId;
  const SamjhaoScreen({super.key, required this.careerId, this.fromCourseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final graph = ref.watch(graphProvider).value;
    final seed = ref.watch(seedDataProvider).value;
    if (graph == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final career = graph.node(careerId);
    if (career == null) {
      return const Scaffold(body: Center(child: Text('रास्ता नहीं मिला')));
    }
    String? courseId = fromCourseId;
    if (courseId == null) {
      for (final n in graph.all) {
        if (graph.careerOf(n.id)?.id == careerId) {
          courseId = n.id;
          break;
        }
      }
    }
    final course = courseId != null ? graph.node(courseId) : null;
    final steps = course != null ? graph.stepsOf(course.id) : const [];
    final plans = ref.watch(plansProvider);
    final planB = plans.planB != null ? graph.node(plans.planB!.careerId) : null;
    final frauds = seed?.fraudPatterns ?? const [];

    Widget section(String title, List<Widget> children) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
              child: Text(title, style: theme.textTheme.titleLarge),
            ),
            ...children,
          ],
        );
    Widget para(String t) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
          child: Text(t, style: theme.textTheme.bodyLarge),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('घर वालों के लिए')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(career.nameHi ?? '',
                style: theme.textTheme.headlineMedium),
          ),
          if (career.oneLineHi != null) para(career.oneLineHi!),

          // 1) रास्ता
          section('1. रास्ता — कदम-दर-कदम', [
            if (course != null) para('चुना रास्ता: ${course.nameHi ?? ''}'),
            for (var i = 0; i < steps.length; i++)
              para('${i + 1}. ${steps[i].nameHi ?? ''}'),
            para('अंत में: ${career.nameHi}'),
          ]),

          // 2) समय
          section('2. समय कितना लगेगा', [
            if (course?.duration != null) para('कुल समय: ${course!.duration}'),
            if (course?.timeToJob != null)
              para('पहली नौकरी तक: ${course!.timeToJob}'),
          ]),

          // 3) ख़र्चा (band me — pakka number kabhi nahi)
          section('3. ख़र्चा कितना आएगा', [
            para('ख़र्चे का अंदाज़: ${costBandLabel(course?.costBand).replaceFirst('ख़र्चा: ', '')}'),
            if (course?.lowCost == true)
              para('यह कम ख़र्चे वाला रास्ता है — सरकारी संस्थान और छात्रवृत्ति से ख़र्चा और घट सकता है।'),
            para('सटीक फ़ीस हर संस्थान की अलग होती है — दाख़िले के समय सरकारी/संस्थान की सूची से मिलान करें।'),
          ]),

          // 4) सुरक्षा (anivarya)
          section('4. सुरक्षा — ठगी से बचें', [
            para('किसी भी रास्ते पर कोई "सीट पक्की" या "नौकरी पक्की" का वादा करके पैसे माँगे, तो वह ठगी है।'),
            for (final f in frauds.take(3))
              para('• ${((f as Map)['title_hi'] ?? '').toString()}'),
            para('पैसे हमेशा संस्थान के आधिकारिक खाते/रसीद से ही दें।'),
          ]),

          // 5) नौकरी
          section('5. नौकरी / काम', [
            if (career.jobsHi != null)
              for (final j in career.jobsHi!) para('• $j'),
            if (career.aDayHi != null) para(career.aDayHi!),
          ]),

          // 6) तारीख़
          section('6. ज़रूरी तारीख़ें', [
            if (course?.examNoteHi != null)
              para(course!.examNoteHi!)
            else
              para('Exam की तारीख़ें हर साल बोर्ड/संस्थान घोषित करता है — रास्ते के पेज पर जाँची हुई तारीख़ दिखेगी।'),
          ]),

          // 7) Plan B
          section('7. Plan B', [
            if (planB != null)
              para('दूसरा रास्ता तैयार है: ${planB.nameHi ?? ''}')
            else
              para('एक रास्ता न बने तो दूसरा रास्ता पहले से सोचकर रखना अच्छा रहता है — बच्चे से Plan B चुनने को कहें।'),
          ]),

          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(AppIcons.listen, color: AppColors.teal),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'यह पेज बड़े अक्षरों में है — घर वालों को पढ़कर सुनाएँ। '
                    'आवाज़ से सुनने की सुविधा अगले कदम में जुड़ेगी।',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
