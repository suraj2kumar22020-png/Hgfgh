import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/node_text.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/chat_bubbles.dart';
import '../../core/widgets/node_widgets.dart';
import '../../core/widgets/water_card.dart';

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

    final en = ref.watch(stringsProvider).en;
    final careerName = nodeName(career, en);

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

    return WaterScaffold(
      appBar: AppBar(
          title: Text(en ? 'For family' : 'घर वालों के लिए')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          // User ki taraf ka sawaal — daayein, violet bubble.
          ChatBubble(
            text: careerName.isNotEmpty
                ? (en
                    ? 'Explain the full path to become $careerName.'
                    : 'मुझे $careerName बनने का पूरा रास्ता समझाओ।')
                : (en
                    ? 'Explain this full path to me.'
                    : 'मुझे यह पूरा रास्ता समझाओ।'),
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
                  nodeOneLine(career, en) == null ? const ['👍', '🔥'] : null,
            ),
            if (nodeOneLine(career, en) != null)
              guide(nodeOneLine(career, en)!, reactions: const ['👍', '🔥']),
          ]),

          // 1) रास्ता
          section(en ? '1. The path — step by step' : '1. रास्ता — कदम-दर-कदम', [
            if (course != null)
              guide(
                  '${en ? 'Chosen path' : 'चुना रास्ता'}: ${nodeName(course, en)}'),
            if (steps.isNotEmpty)
              guide([
                for (var i = 0; i < steps.length; i++)
                  '${i + 1}. ${nodeName(steps[i], en)}'
              ].join('\n')),
            guide('${en ? 'Finally' : 'अंत में'}: ${nodeName(career, en)}'),
          ]),

          // 2) समय
          section(en ? '2. How long it takes' : '2. समय कितना लगेगा', [
            if (course != null && nodeDuration(course, en) != null)
              guide(
                  '${en ? 'Total time' : 'कुल समय'}: ${nodeDuration(course, en)}'),
            if (course != null && nodeTimeToJob(course, en) != null)
              guide(
                  '${en ? 'Time to first job' : 'पहली नौकरी तक'}: ${nodeTimeToJob(course, en)}'),
          ]),

          // 3) ख़र्चा (band me — pakka number kabhi nahi)
          section(en ? '3. What it costs' : '3. ख़र्चा कितना आएगा', [
            guide(en
                ? 'Cost estimate: ${costBandLabel(course?.costBand, en: true).replaceFirst('Cost: ', '')}'
                : 'ख़र्चे का अंदाज़: ${costBandLabel(course?.costBand).replaceFirst('ख़र्चा: ', '')}'),
            if (course?.lowCost == true)
              guide(en
                  ? 'This is a low-cost path — government institutes and scholarships can reduce the cost further.'
                  : 'यह कम ख़र्चे वाला रास्ता है — सरकारी संस्थान और छात्रवृत्ति से ख़र्चा और घट सकता है।'),
            guide(en
                ? 'Exact fees differ by institute — match them with the official institute list at admission time.'
                : 'सटीक फ़ीस हर संस्थान की अलग होती है — दाख़िले के समय सरकारी/संस्थान की सूची से मिलान करें।'),
          ]),

          // 4) सुरक्षा (anivarya)
          section(en ? '4. Safety — avoid fraud' : '4. सुरक्षा — ठगी से बचें', [
            guide(
              en
                  ? 'If anyone on any path asks for money promising a "confirmed seat" or a "confirmed job", that is fraud.'
                  : 'किसी भी रास्ते पर कोई "सीट पक्की" या "नौकरी पक्की" का वादा करके पैसे माँगे, तो वह ठगी है।',
              reactions: const ['👀'],
            ),
            if (frauds.isNotEmpty)
              guide([
                for (final f in frauds.take(3))
                  '• ${((f as Map)[en ? 'title_en' : 'title_hi'] ?? '').toString()}'
              ].join('\n')),
            guide(en
                ? 'Always pay only to the institute\'s official account/receipt.'
                : 'पैसे हमेशा संस्थान के आधिकारिक खाते/रसीद से ही दें।'),
          ]),

          // 5) नौकरी
          section(en ? '5. Job / work' : '5. नौकरी / काम', [
            if (nodeJobs(career, en).isNotEmpty)
              guide([for (final j in nodeJobs(career, en)) '• $j'].join('\n')),
            if (nodeADay(career, en) != null) guide(nodeADay(career, en)!),
          ]),

          // 6) तारीख़
          section(en ? '6. Important dates' : '6. ज़रूरी तारीख़ें', [
            if (course != null && nodeExamNote(course, en) != null)
              guide(nodeExamNote(course, en)!)
            else
              guide(en
                  ? 'Exam dates are announced every year by the board/institute — checked dates will show on the path page.'
                  : 'Exam की तारीख़ें हर साल बोर्ड/संस्थान घोषित करता है — रास्ते के पेज पर जाँची हुई तारीख़ दिखेगी।'),
          ]),

          // 7) Plan B
          section('7. Plan B', [
            if (planB != null)
              guide(
                  '${en ? 'A second path is ready' : 'दूसरा रास्ता तैयार है'}: ${nodeName(planB, en)}')
            else
              guide(en
                  ? 'If one path does not work out, it helps to have a second one thought out in advance — ask the child to choose a Plan B.'
                  : 'एक रास्ता न बने तो दूसरा रास्ता पहले से सोचकर रखना अच्छा रहता है — बच्चे से Plan B चुनने को कहें।'),
          ]),

          const SizedBox(height: 20),
          Row(
            children: [
              Icon(AppIcons.listen, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  en
                      ? 'This page uses large letters — read it out to your family. '
                          'Listening by voice will be added in a later step.'
                      : 'यह पेज बड़े अक्षरों में है — घर वालों को पढ़कर सुनाएँ। '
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
