import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/core/theme/app_theme.dart';
import 'package:raasta/core/widgets/node_widgets.dart';

void main() {
  testWidgets('theme + badges render hote hain (design system smoke)',
      (tester) async {
    const node = RoadmapNode(
      id: 'x',
      type: NodeType.course,
      nameHi: 'टेस्ट रास्ता',
      stateSensitive: true,
      entryMode: 'no-entrance',
      lowCost: true,
      status: NodeStatus.live,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: buildRaastaTheme(dark: false),
        home: const Scaffold(body: NodeBadges(node: node)),
      ),
    );
    expect(find.text('Bina entrance'), findsOneWidget);
    expect(find.text('कम ख़र्चे वाला रास्ता'), findsOneWidget);
    expect(find.text('हर राज्य में अलग'), findsOneWidget);
  });

  test('design tokens v4 ke anusaar hain', () {
    expect(AppColors.teal, const Color(0xFF0F766E));
    expect(AppColors.haldi, const Color(0xFFB45309));
    final theme = buildRaastaTheme(dark: false);
    expect(theme.textTheme.bodyLarge?.fontSize, 17);
    expect(theme.textTheme.bodyLarge?.height, 1.65);
  });
}
