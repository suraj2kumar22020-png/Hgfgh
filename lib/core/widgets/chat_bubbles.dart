import 'package:flutter/material.dart';

/// Chat-bubble UI — user ke bheje hue shadcn-style `Bubble` demo ka Flutter
/// roop (Bubble / BubbleGroup / BubbleReactions). React code yahan nahi
/// chalta, isliye wahi look Flutter widgets me banayi gayi hai:
/// - start (baayein) / end (daayein) alignment,
/// - `primary` variant: teal bhara bubble, safed text (apni taraf ki baat),
/// - `muted` variant: halka surface bubble, gehra text (saamne wale ki baat),
/// - group me bubbles paas-paas, kam gap ke saath,
/// - bubble ke neeche chhoti reaction pill.
/// Samjhao screen me guide ki baatein isi shakal me dikhti hain — yeh sirf
/// presentation hai, koi chat/AI feature nahi.
enum ChatBubbleAlign { start, end }

enum ChatBubbleVariant { primary, muted }

/// Ek akela chat bubble. [reactions] diya jaye to bubble ke neeche
/// [ChatBubbleReactions] pill chipki hui dikhti hai (demo jaisi).
class ChatBubble extends StatelessWidget {
  final String text;
  final ChatBubbleAlign align;
  final ChatBubbleVariant variant;
  final TextStyle? style;
  final List<String>? reactions;

  const ChatBubble({
    super.key,
    required this.text,
    this.align = ChatBubbleAlign.start,
    this.variant = ChatBubbleVariant.muted,
    this.style,
    this.reactions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final isStart = align == ChatBubbleAlign.start;

    final Color bg;
    final Color fg;
    if (variant == ChatBubbleVariant.primary) {
      bg = scheme.primary;
      fg = scheme.onPrimary;
    } else {
      bg = dark ? const Color(0xFF242424) : const Color(0xFFECECE8);
      fg = scheme.onSurface;
    }

    // Gol kinare; bubble wali taraf (neeche ka bahari kona) halki nok —
    // wahi kone par radius kam, baaki teenon par zyada.
    const big = Radius.circular(20);
    const tail = Radius.circular(6);
    final radius = BorderRadius.only(
      topLeft: big,
      topRight: big,
      bottomLeft: isStart ? tail : big,
      bottomRight: isStart ? big : tail,
    );

    final bubble = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: variant == ChatBubbleVariant.muted
            ? Border.all(color: dark ? Colors.white12 : const Color(0xFFE0E0DB))
            : null,
      ),
      child: Text(
        text,
        style: (style ?? theme.textTheme.bodyLarge)?.copyWith(color: fg),
      ),
    );

    final maxWidth = MediaQuery.sizeOf(context).width * 0.84;
    final Widget content;
    if (reactions == null || reactions!.isEmpty) {
      content = bubble;
    } else {
      content = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            isStart ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          bubble,
          Transform.translate(
            offset: Offset(isStart ? 12 : -12, -7),
            child: ChatBubbleReactions(reactions: reactions!),
          ),
        ],
      );
    }

    return Align(
      alignment: isStart ? Alignment.centerLeft : Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: content,
      ),
    );
  }
}

/// Ek hi taraf ke 2-3 bubbles ka group — demo ke `BubbleGroup` jaisa:
/// bubbles paas-paas, beech me sirf 4dp ka gap.
class ChatBubbleGroup extends StatelessWidget {
  final List<ChatBubble> bubbles;
  final ChatBubbleAlign align;

  const ChatBubbleGroup({
    super.key,
    required this.bubbles,
    this.align = ChatBubbleAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    if (bubbles.isEmpty) return const SizedBox.shrink();
    final children = <Widget>[];
    for (var i = 0; i < bubbles.length; i++) {
      if (i > 0) children.add(const SizedBox(height: 4));
      children.add(bubbles[i]);
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: align == ChatBubbleAlign.start
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: children,
    );
  }
}

/// Bubble ke neeche chipki chhoti reaction pill — demo ke
/// `BubbleReactions` jaisi (jaise 👍 🔥 👀 +2, text roop me).
class ChatBubbleReactions extends StatelessWidget {
  final List<String> reactions;

  const ChatBubbleReactions({super.key, required this.reactions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(999),
        border:
            Border.all(color: dark ? Colors.white24 : const Color(0xFFD8D8D2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(dark ? 0.35 : 0.08),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < reactions.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Text(reactions[i], style: const TextStyle(fontSize: 13, height: 1.2)),
          ],
        ],
      ),
    );
  }
}
