import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/node.dart';
import '../../core/data/node_text.dart';
import '../../core/i18n/strings.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_icons.dart';
import '../../core/widgets/extras_cards.dart';
import '../../core/widgets/water_card.dart';

/// Roadmap screen — **Flowing Light Path** layout (user ka chuna hua),
/// Liquid Water Glass rang-roop me:
/// sabse upar us field ki ASAL photo aur manzil (goal),
/// kadam neeche ki ore ultate kram me — sabse pehla kadam sabse neeche,
/// taaki nazar neeche (shuruaat) se upar (manzil) tak behti lahar ki
/// tarah chale. Beech me behti hui aqua rekha aur boondein (node gole).
/// Neeche "Yeh Mera Goal Hai" select; goal Home par dikhta hai,
/// hatana bhi yahin se hota hai.
class RoadmapScreen extends ConsumerWidget {
  final String fieldId;
  const RoadmapScreen({super.key, required this.fieldId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final p = paletteOf(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final catalogAsync = ref.watch(catalogProvider);
    final graphAsync = ref.watch(graphProvider);
    final goalId = ref.watch(goalProvider);

    return WaterScaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(AppIcons.back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Roadmap'),
      ),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (catalog) {
          final field = catalog.byId(fieldId);
          if (field == null) {
            return Center(child: Text(s.noResults));
          }
          if (!field.ready) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FieldIconBadge(field: field, size: 64),
                    const SizedBox(height: 14),
                    Text(field.name(en),
                        style: theme.textTheme.titleLarge,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    Text(s.roadmapBuildingMsg,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            );
          }
          return graphAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (graph) {
              final path = graph.node(field.pathId!);
              if (path == null) {
                return Center(child: Text(s.roadmapBuildingMsg));
              }
              final steps = graph.stepsOf(path.id);
              final career = graph.careerOf(path.id);
              final isGoal = goalId == field.id;
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  // ---------- Sabse upar: asal photo + manzil ----------
                  SizedBox(
                    height: 230,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          field.photoAsset,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.aquaLight,
                                  AppColors.aquaDeep
                                ],
                              ),
                            ),
                            child: const Icon(AppIcons.goal,
                                size: 64, color: Colors.white54),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                AppColors.aquaDeep.withOpacity(0.55),
                              ],
                              stops: const [0.35, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 14,
                          right: 14,
                          bottom: 12,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(22),
                            child: BackdropFilter(
                              filter:
                                  ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                padding:
                                    const EdgeInsets.fromLTRB(14, 12, 14, 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.white.withOpacity(0.30),
                                      Colors.white.withOpacity(0.12),
                                    ],
                                  ),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.55),
                                      width: 1.2),
                                ),
                                child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.22),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                                child: Text(
                                  s.goalWord,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.2),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                field.name(en),
                                style: theme.textTheme.headlineMedium
                                    ?.copyWith(color: Colors.white),
                              ),
                              if (field.oneLine(en) != null)
                                Text(
                                  field.oneLine(en)!,
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(
                                          color: Colors.white
                                              .withOpacity(0.92)),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                        ),
                      ],
                    ),
                  ),
                  // ---------- Goal select / hatana ----------
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 2),
                    child: isGoal
                        ? WaterCard(
                            margin: EdgeInsets.zero,
                            color: p.heroTint,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              child: Row(
                                children: [
                                  const Icon(AppIcons.goal,
                                      color: AppColors.aquaDeep),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(s.goalSet,
                                        style:
                                            theme.textTheme.titleMedium),
                                  ),
                                  TextButton(
                                    onPressed: () => ref
                                        .read(goalProvider.notifier)
                                        .clearGoal(),
                                    child: Text(s.removeGoal),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : GradientButton(
                            label: s.setGoal,
                            icon: AppIcons.goal,
                            onPressed: () => ref
                                .read(goalProvider.notifier)
                                .setGoal(field.id),
                          ),
                  ),
                  if (nodeDesc(path, en) != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Text(nodeDesc(path, en)!,
                          style: theme.textTheme.bodyLarge),
                    ),
                  // ---------- Flowing Light Path: ghumavdar rasta ----------
                  _FlowingPath(steps: steps, en: en, fieldId: fieldId),
                  // ---------- Career ki gehri jankari ----------
                  if (career != null)
                    _CareerDetails(career: career, pathId: path.id, en: en, s: s),
                  const SizedBox(height: 14),
                  SuccessStoryCard(field: field),
                  const SizedBox(height: 14),
                  ScholarshipsCard(field: field),
                  const SizedBox(height: 26),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Flowing Light Path — teda-medha (S-curve) rasta jo neeche (start) se
/// upar (goal) tak jata hai. Raste par light chalti hai (traveling orb),
/// user ke maujooda kadam tak rasta "lit" hai aur wahan blue glow hai.
/// Kadam ultate kram me lage hain — pehla kadam sabse neeche.
class _FlowingPath extends ConsumerStatefulWidget {
  const _FlowingPath(
      {required this.steps, required this.en, required this.fieldId});

  final List<RoadmapNode> steps;
  final bool en;
  final String fieldId;

  @override
  ConsumerState<_FlowingPath> createState() => _FlowingPathState();
}

class _FlowingPathState extends ConsumerState<_FlowingPath>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orb;
  final List<GlobalKey> _keys = [];
  List<double> _heights = const [];

  int get _rowCount => widget.steps.length + 1;

  /// Kadam number (neeche se 1-based; 0 = start) ka curve par x.
  static double xFor(int stepNumber, double width) {
    final phase = (stepNumber - 1) * 0.92;
    return width * (0.5 + 0.33 * math.sin(phase));
  }

  @override
  void initState() {
    super.initState();
    _orb = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 4200))
      ..repeat();
  }

  @override
  void dispose() {
    _orb.dispose();
    super.dispose();
  }

  void _measure() {
    if (!mounted || _keys.length != _rowCount) return;
    final hs = <double>[];
    for (final k in _keys) {
      final box = k.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) return;
      hs.add(box.size.height);
    }
    var changed = hs.length != _heights.length;
    if (!changed) {
      for (var i = 0; i < hs.length; i++) {
        if ((hs[i] - _heights[i]).abs() > 0.5) {
          changed = true;
          break;
        }
      }
    }
    if (changed) setState(() => _heights = hs);
  }

  @override
  Widget build(BuildContext context) {
    final plans = ref.watch(plansProvider);
    var current = widget.steps.length;
    for (var i = 0; i < widget.steps.length; i++) {
      if (!plans.doneSteps.contains(widget.steps[i].id)) {
        current = i + 1;
        break;
      }
    }
    while (_keys.length < _rowCount) {
      _keys.add(GlobalKey());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());

    final s = ref.watch(stringsProvider);
    final rows = <Widget>[];
    for (var d = 0; d < widget.steps.length; d++) {
      final number = widget.steps.length - d;
      rows.add(_PathRow(
        key: _keys[d],
        step: widget.steps[number - 1],
        number: number,
        en: widget.en,
        isCurrent: number == current,
        fieldId: widget.fieldId,
      ));
    }
    rows.add(_StartRow(key: _keys[_rowCount - 1], s: s));

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _PathPainter(
                heights: _heights,
                totalSteps: widget.steps.length,
                currentStep: current,
                animation: _orb,
              ),
            ),
          ),
          Column(children: rows),
        ],
      ),
    );
  }
}

/// Curve + lit hissa + traveling orb + current-step glow paint karta hai.
class _PathPainter extends CustomPainter {
  _PathPainter({
    required this.heights,
    required this.totalSteps,
    required this.currentStep,
    required this.animation,
  }) : super(repaint: animation);

  final List<double> heights;
  final int totalSteps;
  final int currentStep;
  final Animation<double> animation;

  Path _smoothPath(List<Offset> pts) {
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length - 1; i++) {
      final mid = Offset(
          (pts[i].dx + pts[i + 1].dx) / 2, (pts[i].dy + pts[i + 1].dy) / 2);
      path.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
    }
    path.lineTo(pts.last.dx, pts.last.dy);
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (heights.length != totalSteps + 1) return;
    // Node centers — upar (goal side) se neeche (start) tak.
    final centers = <Offset>[];
    var y = 0.0;
    for (var d = 0; d <= totalSteps; d++) {
      final stepNumber = totalSteps - d;
      centers.add(Offset(
          _FlowingPathState.xFor(stepNumber, size.width), y + heights[d] / 2));
      y += heights[d];
    }
    final pts = <Offset>[
      Offset(centers.first.dx, -6),
      ...centers,
      Offset(centers.last.dx, size.height + 6),
    ];
    final path = _smoothPath(pts);
    final metric = path.computeMetrics().first;
    final total = metric.length;

    // Current kadam ke node tak ki doori (upari sire se).
    final curIdx = totalSteps - currentStep;
    final topPath = _smoothPath(pts.sublist(0, curIdx + 2));
    final lenToCurrent = topPath.computeMetrics().first.length;

    final rect = Offset.zero & size;
    // Poore raste ki halki neeli chamak.
    canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 11
          ..strokeCap = StrokeCap.round
          ..color = AppColors.aqua.withOpacity(0.16));
    // Base path — upar halka, neeche gehra gradient.
    canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4.5
          ..strokeCap = StrokeCap.round
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.aquaLight, AppColors.aqua],
          ).createShader(rect)
          ..color = Colors.white.withOpacity(0.55));

    // Lit hissa — start se current kadam tak.
    if (total > lenToCurrent + 1) {
      final lit = metric.extractPath(lenToCurrent, total);
      canvas.drawPath(
          lit,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 10
            ..strokeCap = StrokeCap.round
            ..color = AppColors.aqua.withOpacity(0.30));
      canvas.drawPath(
          lit,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round
            ..color = AppColors.aqua);

      // Traveling light orb — start se current kadam ki ore chalti roshni.
      final t = animation.value;
      final dist = total - t * (total - lenToCurrent);
      final tangent = metric.getTangentForOffset(dist);
      if (tangent != null) {
        final p = tangent.position;
        canvas.drawCircle(
            p, 15, Paint()..color = AppColors.aqua.withOpacity(0.28));
        canvas.drawCircle(
            p, 8, Paint()..color = AppColors.aquaLight.withOpacity(0.75));
        canvas.drawCircle(p, 4, Paint()..color = Colors.white);
      }
    }

    // Current kadam par pulsing blue glow.
    final cur = centers[curIdx];
    final pulse = 0.5 + 0.5 * math.sin(animation.value * 2 * math.pi);
    canvas.drawCircle(cur, 30 + 7 * pulse,
        Paint()..color = AppColors.aqua.withOpacity(0.13 + 0.08 * pulse));
    canvas.drawCircle(
        cur,
        25,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = AppColors.aqua.withOpacity(0.35 + 0.3 * pulse));
  }

  @override
  bool shouldRepaint(covariant _PathPainter old) =>
      old.heights != heights ||
      old.currentStep != currentStep ||
      old.totalSteps != totalSteps;
}

/// Ek kadam — card curve ke ek ore, node-gola curve par.
/// Card par tick = kadam pura (progress save hoti hai).
class _PathRow extends ConsumerWidget {
  const _PathRow({
    super.key,
    required this.step,
    required this.number,
    required this.en,
    required this.isCurrent,
    required this.fieldId,
  });

  final RoadmapNode step;
  final int number;
  final bool en;
  final bool isCurrent;
  final String fieldId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final plans = ref.watch(plansProvider);
    final done = plans.doneSteps.contains(step.id);
    final duration = nodeDuration(step, en);
    final eligibility = nodeEligibility(step, en);
    final examNote = nodeExamNote(step, en);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cx = _FlowingPathState.xFor(number, w);
        final nodeOnLeft = cx < w / 2;
        final card = WaterCard(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        nodeName(step, en),
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    Checkbox(
                      value: done,
                      onChanged: (_) => ref
                          .read(plansProvider.notifier)
                          .toggleStep(step.id),
                    ),
                  ],
                ),
                if (duration != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Row(
                      children: [
                        const Icon(AppIcons.time,
                            size: 16, color: AppColors.aquaDeep),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text('${s.duration}: $duration',
                              style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ),
                if (nodeOneLine(step, en) != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(nodeOneLine(step, en)!,
                        style: theme.textTheme.bodyMedium),
                  ),
                if (eligibility != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(AppIcons.factCheck,
                            size: 16, color: AppColors.aquaDeep),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text('${s.eligibility}: $eligibility',
                              style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ),
                if (examNote != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(AppIcons.exam,
                            size: 16, color: AppColors.aquaDeep),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text('${s.exam}: $examNote',
                              style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
        final circle = Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: done
                  ? const [Color(0xFF4ADE80), AppColors.success]
                  : const [AppColors.aquaLight, AppColors.aqua],
            ),
            border: Border.all(color: Colors.white, width: 2.4),
            boxShadow: [
              BoxShadow(
                color: AppColors.aqua.withOpacity(isCurrent ? 0.55 : 0.35),
                blurRadius: isCurrent ? 20 : 10,
                spreadRadius: isCurrent ? 3 : 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipOval(
            child: Stack(
              children: [
                GlassSheen(borderRadius: BorderRadius.circular(23)),
                Center(
                  child: done
                      ? const Icon(AppIcons.check,
                          color: Colors.white, size: 22)
                      : Text(
                          '$number',
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 17),
                        ),
                ),
              ],
            ),
          ),
        );
        return Stack(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                  nodeOnLeft ? cx + 32 : 16, 7, nodeOnLeft ? 16 : w - cx + 32, 7),
              child: card,
            ),
            Positioned(
              left: cx - 23,
              top: 0,
              bottom: 0,
              child: Center(child: circle),
            ),
            // Padhai Plan — current kadam ke glow ke theek bagal chhota button;
            // click par poora padhai vivaran (kitabein, samay, har kadam).
            if (isCurrent)
              Positioned(
                top: 0,
                left: nodeOnLeft ? cx + 38 : null,
                right: nodeOnLeft ? null : w - cx + 38,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => context.push('/padhai/$fieldId'),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.aquaLight, AppColors.aquaDeep],
                        ),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: Colors.white, width: 1.4),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.aqua.withOpacity(0.5),
                            blurRadius: 12,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(AppIcons.book,
                              size: 14, color: Colors.white),
                          const SizedBox(width: 5),
                          Text(
                            en ? 'Padhai Plan' : 'पढ़ाई प्लान',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Neeche ka start marker — curve ke aakhiri sire par boond-gola.
class _StartRow extends StatelessWidget {
  const _StartRow({super.key, required this.s});

  final S s;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cx = _FlowingPathState.xFor(0, w);
        final onLeft = cx < w / 2;
        return SizedBox(
          height: 62,
          child: Stack(
            children: [
              Positioned(
                left: onLeft ? cx + 34 : null,
                right: onLeft ? null : w - cx + 34,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(s.startHere,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: AppColors.aquaDeep)),
                ),
              ),
              Positioned(
                left: cx - 23,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.aquaLight, AppColors.aquaDeep],
                      ),
                      border: Border.all(color: Colors.white, width: 2.4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.aqua.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Stack(
                        children: [
                          GlassSheen(borderRadius: BorderRadius.circular(23)),
                          const Center(
                            child: Icon(AppIcons.drop,
                                color: Colors.white, size: 21),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Career node ki gehri jankari — naukri, ek din, badhat, samay.
class _CareerDetails extends StatelessWidget {
  final RoadmapNode career;
  final String pathId;
  final bool en;
  final S s;
  const _CareerDetails(
      {required this.career, required this.pathId, required this.en, required this.s});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final jobs = nodeJobs(career, en);
    final aDay = nodeADay(career, en);
    final growth = nodeGrowth(career, en);
    final t2j = nodeTimeToJob(career, en);
    final desc = nodeDesc(career, en);
    if (jobs.isEmpty &&
        aDay == null &&
        growth.isEmpty &&
        t2j == null &&
        desc == null) {
      return const SizedBox.shrink();
    }
    return WaterCard(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(nodeName(career, en), style: theme.textTheme.titleLarge),
            if (desc != null) ...[
              const SizedBox(height: 6),
              Text(desc, style: theme.textTheme.bodyLarge),
            ],
            if (t2j != null) ...[
              const SizedBox(height: 10),
              _DetailLine(
                  icon: AppIcons.time, label: s.timeToJob, text: t2j),
            ],
            if (jobs.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(s.jobs, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              for (final j in jobs)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(AppIcons.check,
                          size: 17, color: AppColors.success),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(j, style: theme.textTheme.bodyMedium)),
                    ],
                  ),
                ),
            ],
            if (aDay != null) ...[
              const SizedBox(height: 10),
              Text(s.aDay, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(aDay, style: theme.textTheme.bodyLarge),
            ],
            if (growth.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(s.growth, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              for (final g in growth)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(AppIcons.chart,
                          size: 17, color: AppColors.aquaDeep),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(g, style: theme.textTheme.bodyMedium)),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 14),
            GradientButton(
              label: s.samjhao,
              icon: AppIcons.family,
              onPressed: () => context.push(
                  '/samjhao/${career.id}?from=$pathId'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final IconData icon;
  final String label;
  final String text;
  const _DetailLine(
      {required this.icon, required this.label, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.aquaDeep),
        const SizedBox(width: 6),
        Expanded(
          child: Text('$label: $text', style: theme.textTheme.bodyLarge),
        ),
      ],
    );
  }
}
