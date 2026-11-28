import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/chat_bubbles.dart';
import '../../core/widgets/node_widgets.dart';
import '../../core/widgets/obsidian_card.dart';

/// Samjhao Mode (v4 §8.1 / F13): ek path ka saada saransh, bade aksharon me,
/// maa-baap ke liye. Auto-play kram (v4 §8.1 se tay):
/// रास्ता → समय → ख़र्चा → सुरक्षा → नौकरी → तारीख़ → Plan B.
/// (Awaaz/TTS is kadam me nahi juda — screen padhkar sunane layak bani hai;
///  TTS wiring agla kadam hai, report me spasht hai.)
///
/// Presentation: content ab chat-bubbles ki shakal me dikhta hai — jaise
/// koi guide baat-cheet me samjha raha ho. Guide (Raasta) ki baatein
/// baayein muted bubbles me, section ke hisaab se groups me; shuruaat me
/// user ki taraf ka ek daayein (violet) bubble — chune hue career ka sawaal.
/// Yeh sirf maujooda content ki nayi shakal hai — app me AI/chat nahi hai.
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

    final careerName = career.nameHi ?? '';

    ChatBubble guide(String text, {List<String>? reactions}) => ChatBubble(
          text: text,
          align: ChatBubbleAlign.start,
          variant: ChatBubbleVariant.muted,
          reactions: reactions,
        );

    // Ek section: chhota heading + uske bubbles ka group. Bubble na ho to
    // section hi nahi dikhta (khaali heading chat me ajeeb lagti hai).
    Widget section(String title, List<ChatBubble> bubbles) {
      if (bubbles.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            ChatBubbleGroup(bubbles: bubbles),
          ],
        ),
      );
    }

    return ObsidianScaffold(
      appBar: AppBar(title: const Text('घर वालों के लिए')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          // User ki taraf ka sawaal — daayein, violet bubble.
          ChatBubble(
            text: careerName.isNotEmpty
                ? 'मुझे $careerName बनने का पूरा रास्ता समझाओ।'
                : 'मुझे यह पूरा रास्ता समझाओ।',
            align: ChatBubbleAlign.end,
            variant: ChatBubbleVariant.primary,
          ),
          const SizedBox(height: 16),

          // Guide ka jawaab shuru — career ka naam + ek-line parichay.
          ChatBubbleGroup(bubbles: [
            ChatBubble(
              text: careerName,
              align: ChatBubbleAlign.start,
              variant: ChatBubbleVariant.muted,
              style: theme.textTheme.titleLarge,
              reactions:
                  career.oneLineHi == null ? const ['👍', '🔥'] : null,
            ),
            if (career.oneLineHi != null)
              guide(career.oneLineHi!, reactions: const ['👍', '🔥']),
          ]),

          // 1) रास्ता
          section('1. रास्ता — कदम-दर-कदम', [
            if (course != null) guide('चुना रास्ता: ${course.nameHi ?? ''}'),
            if (steps.isNotEmpty)
              guide([
                for (var i = 0; i < steps.length; i++)
                  '${i + 1}. ${steps[i].nameHi ?? ''}'
              ].join('\n')),
            guide('अंत में: ${career.nameHi}'),
          ]),

          // 2) समय
          section('2. समय कितना लगेगा', [
            if (course?.duration != null) guide('कुल समय: ${course!.duration}'),
            if (course?.timeToJob != null)
              guide('पहली नौकरी तक: ${course!.timeToJob}'),
          ]),

          // 3) ख़र्चा (band me — pakka number kabhi nahi)
          section('3. ख़र्चा कितना आएगा', [
            guide('ख़र्चे का अंदाज़: ${costBandLabel(course?.costBand).replaceFirst('ख़र्चा: ', '')}'),
            if (course?.lowCost == true)
              guide('यह कम ख़र्चे वाला रास्ता है — सरकारी संस्थान और छात्रवृत्ति से ख़र्चा और घट सकता है।'),
            guide('सटीक फ़ीस हर संस्थान की अलग होती है — दाख़िले के समय सरकारी/संस्थान की सूची से मिलान करें।'),
          ]),

          // 4) सुरक्षा (anivarya)
          section('4. सुरक्षा — ठगी से बचें', [
            guide(
              'किसी भी रास्ते पर कोई "सीट पक्की" या "नौकरी पक्की" का वादा करके पैसे माँगे, तो वह ठगी है।',
              reactions: const ['👀'],
            ),
            if (frauds.isNotEmpty)
              guide([
                for (final f in frauds.take(3))
                  '• ${((f as Map)['title_hi'] ?? '').toString()}'
              ].join('\n')),
            guide('पैसे हमेशा संस्थान के आधिकारिक खाते/रसीद से ही दें।'),
          ]),

          // 5) नौकरी
          section('5. नौकरी / काम', [
            if (career.jobsHi != null && career.jobsHi!.isNotEmpty)
              guide([for (final j in career.jobsHi!) '• $j'].join('\n')),
            if (career.aDayHi != null) guide(career.aDayHi!),
          ]),

          // 6) तारीख़
          section('6. ज़रूरी तारीख़ें', [
            if (course?.examNoteHi != null)
              guide(course!.examNoteHi!)
            else
              guide('Exam की तारीख़ें हर साल बोर्ड/संस्थान घोषित करता है — रास्ते के पेज पर जाँची हुई तारीख़ दिखेगी।'),
          ]),

          // 7) Plan B
          section('7. Plan B', [
            if (planB != null)
              guide('दूसरा रास्ता तैयार है: ${planB.nameHi ?? ''}')
            else
              guide('एक रास्ता न बने तो दूसरा रास्ता पहले से सोचकर रखना अच्छा रहता है — बच्चे से Plan B चुनने को कहें।'),
          ]),

          const SizedBox(height: 20),
          Row(
            children: [
              Icon(AppIcons.listen, color: theme.colorScheme.primary),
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
        ],
      ),
    );
  }
}
