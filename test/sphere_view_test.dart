import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/node.dart';
import 'package:raasta/features/tree/sphere_view.dart';

RoadmapNode _node(String id, String name) => RoadmapNode(
      id: id,
      type: NodeType.choice,
      nameHi: name,
      stateSensitive: false,
      status: NodeStatus.live,
    );

void main() {
  test('fibonacci sphere: har bindu unit gola par hota hai', () {
    for (final n in [2, 5, 8, 21]) {
      final pts = fibonacciSphere(n);
      expect(pts.length, n);
      for (final p in pts) {
        final len = math.sqrt(p.x * p.x + p.y * p.y + p.z * p.z);
        expect(len, closeTo(1.0, 1e-9));
      }
    }
  });

  test('fibonacci sphere: ek hi card saamne beech me', () {
    final pts = fibonacciSphere(1);
    expect(pts.single.z, 1.0);
    expect(pts.single.x, 0.0);
    expect(pts.single.y, 0.0);
    expect(fibonacciSphere(0), isEmpty);
  });

  testWidgets('sphere view render hota hai — headline + card naam',
      (tester) async {
    final kids = [_node('a', 'पहला'), _node('b', 'दूसरा'), _node('c', 'तीसरा')];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SphereView(
            headline: 'अपना रास्ता चुनो',
            children: kids,
            onTapNode: (_) {},
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('अपना रास्ता चुनो'), findsOneWidget);
    expect(find.text('पहला'), findsOneWidget);
    expect(find.text('दूसरा'), findsOneWidget);
    // Drag karne par koi error nahi aana chahiye.
    await tester.drag(find.byType(SphereView), const Offset(120, 40));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('तीसरा'), findsOneWidget);
  });
}
