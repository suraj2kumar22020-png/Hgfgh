import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../core/data/node.dart';
import '../../core/data/node_text.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/node_icons.dart';

/// Ek bindu gola (unit sphere) par — Fibonacci bantwara se mila.
class SpherePoint {
  final double x;
  final double y;
  final double z;
  const SpherePoint(this.x, this.y, this.z);
}

/// Reference web design wala Fibonacci sphere bantwara:
/// N cards, GA = π(3−√5), y = 1 − (i/(N−1))·2, rad = √(1−y²),
/// theta = i·GA, x = cos(theta)·rad, z = sin(theta)·rad.
List<SpherePoint> fibonacciSphere(int n) {
  if (n <= 0) return const [];
  if (n == 1) return const [SpherePoint(0, 0, 1)];
  final ga = math.pi * (3 - math.sqrt(5));
  return List<SpherePoint>.generate(n, (i) {
    final y = 1 - (i / (n - 1)) * 2;
    final rad = math.sqrt(math.max(0.0, 1 - y * y));
    final theta = i * ga;
    return SpherePoint(math.cos(theta) * rad, y, math.sin(theta) * rad);
  });
}

/// Pehle yaw (Y-aksh), phir pitch (X-aksh) ghumao.
SpherePoint _rotate(SpherePoint p, double yaw, double pitch) {
  final cy = math.cos(yaw);
  final sy = math.sin(yaw);
  final x1 = p.x * cy + p.z * sy;
  final z1 = -p.x * sy + p.z * cy;
  final cp = math.cos(pitch);
  final sp = math.sin(pitch);
  final y2 = p.y * cp - z1 * sp;
  final z2 = p.y * sp + z1 * cp;
  return SpherePoint(x1, y2, z2);
}

/// Ghumta hua 3D gola — beech me sthir headline, drag se rotation,
/// chhodne par inertia + dheema auto-rotate, scroll/pinch se halka zoom.
/// Background shudh kaala, halki vignette ke saath (reference jaisa).
class SphereView extends StatefulWidget {
  final String headline;
  final List<RoadmapNode> children;
  final ValueChanged<RoadmapNode> onTapNode;
  final bool en;

  const SphereView({
    super.key,
    required this.headline,
    required this.children,
    required this.onTapNode,
    this.en = false,
  });

  @override
  State<SphereView> createState() => _SphereViewState();
}

class _SphereViewState extends State<SphereView>
    with SingleTickerProviderStateMixin {
  static const double _persp = 820;
  static const double _autoSpeed = 0.10; // rad/s — dheema camera-loop

  late final Ticker _ticker;
  Duration _last = Duration.zero;

  double _yaw = 0.4;
  double _pitch = 0.12;
  double _vYaw = 0;
  double _vPitch = 0;
  double _zoom = 1.0;
  double _startZoom = 1.0;
  bool _dragging = false;

  late List<SpherePoint> _points;

  @override
  void initState() {
    super.initState();
    _points = fibonacciSphere(widget.children.length);
    _ticker = createTicker(_onTick)..start();
  }

  @override
  void didUpdateWidget(covariant SphereView old) {
    super.didUpdateWidget(old);
    if (old.children.length != widget.children.length) {
      _points = fibonacciSphere(widget.children.length);
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    if (_last == Duration.zero) {
      _last = elapsed;
      return;
    }
    var dt = (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    if (dt <= 0) return;
    if (dt > 0.05) dt = 0.05;
    if (!_dragging) {
      final decay = math.exp(-1.6 * dt);
      _vYaw *= decay;
      _vPitch *= decay;
      _yaw += (_autoSpeed + _vYaw) * dt;
      _pitch = (_pitch + _vPitch * dt).clamp(-0.95, 0.95);
    }
    if (mounted) setState(() {});
  }

  void _onScaleStart(ScaleStartDetails d) {
    _dragging = true;
    _startZoom = _zoom;
    _vYaw = 0;
    _vPitch = 0;
  }

  void _onScaleUpdate(ScaleUpdateDetails d) {
    if (d.pointerCount >= 2) {
      _zoom = (_startZoom * d.scale).clamp(0.8, 1.3);
    } else {
      const k = 0.0052;
      final dx = d.focalPointDelta.dx;
      final dy = d.focalPointDelta.dy;
      _yaw += dx * k;
      _pitch = (_pitch + dy * k).clamp(-0.95, 0.95);
      // Inertia ke liye halki velocity yaad rakho (px/event → rad/s anumaan).
      _vYaw = _vYaw * 0.6 + dx * k * 60 * 0.4;
      _vPitch = _vPitch * 0.6 + dy * k * 60 * 0.4;
    }
    if (mounted) setState(() {});
  }

  void _onScaleEnd(ScaleEndDetails d) {
    _dragging = false;
    const k = 0.0052;
    _vYaw = (d.velocity.pixelsPerSecond.dx * k).clamp(-6.0, 6.0);
    _vPitch = (d.velocity.pixelsPerSecond.dy * k).clamp(-6.0, 6.0);
  }

  void _onPointerSignal(PointerSignalEvent e) {
    if (e is PointerScrollEvent) {
      final f = e.scrollDelta.dy < 0 ? 1.07 : 0.93;
      setState(() => _zoom = (_zoom * f).clamp(0.8, 1.3));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 0.95,
          colors: [Color(0xFF1E1E2A), Color(0xFF101016)],
          stops: [0.0, 1.0],
        ),
      ),
      child: ClipRect(
        child: Listener(
          onPointerSignal: _onPointerSignal,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onScaleStart: _onScaleStart,
            onScaleUpdate: _onScaleUpdate,
            onScaleEnd: _onScaleEnd,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                final r = math.max(
                        105.0, math.min(300.0, math.min(h * 0.36, w * 0.44))) *
                    _zoom;
                final cw = (r * 0.52).clamp(86.0, 146.0);
                final ch = cw * 0.88;

                final rotated = [
                  for (final p in _points) _rotate(p, _yaw, _pitch)
                ];
                final order = List<int>.generate(rotated.length, (i) => i)
                  ..sort((a, b) => rotated[a].z.compareTo(rotated[b].z));

                final back = <Widget>[];
                final front = <Widget>[];
                for (final i in order) {
                  final card = _positionedCard(
                      rotated[i], widget.children[i], r, cw, ch);
                  if (rotated[i].z < 0) {
                    back.add(card);
                  } else {
                    front.add(card);
                  }
                }

                return Transform(
                  transform: Matrix4.identity()..setEntry(3, 2, 1 / _persp),
                  alignment: Alignment.center,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ...back,
                      _headline(),
                      ...front,
                      // Vignette — kinare aur gehre kaale.
                      const IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment.center,
                              radius: 0.92,
                              colors: [
                                Color(0x00000000),
                                Color(0x00000000),
                                Color(0x8C000000),
                              ],
                              stops: [0.0, 0.55, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Headline golay ke kendr par sthir — gola ghumta hai, yeh nahi.
  /// Peeche ke cards iske neeche, aage ke cards iske upar se guzarte hain.
  Widget _headline() {
    return IgnorePointer(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            widget.headline,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w600,
              height: 1.15,
              color: Colors.white,
              shadows: [Shadow(color: Color(0x8C000000), blurRadius: 26)],
            ),
          ),
        ),
      ),
    );
  }

  Widget _positionedCard(
      SpherePoint v, RoadmapNode node, double r, double cw, double ch) {
    final lon = math.atan2(v.x, v.z);
    final lat = math.asin(v.y.clamp(-1.0, 1.0));
    final depthT = (v.z + 1) / 2; // 0 = sabse peeche, 1 = sabse aage
    final wash = (1 - depthT) * 0.74; // reference figure::after wala kaala wash
    final m = Matrix4.identity()
      ..translate(v.x * r, -v.y * r, v.z * r)
      ..rotateY(lon)
      ..rotateX(-lat);
    // Sirf aage wale aadhe gole ke cards tap honge — peeche walon par
    // galat tap nahi lagega.
    final tappable = v.z >= -0.05;
    return Center(
      key: ValueKey(node.id),
      child: Transform(
        alignment: Alignment.center,
        transform: m,
        child: SizedBox(
          width: cw,
          height: ch,
          child: _SphereCard(
            en: widget.en,
            node: node,
            wash: wash,
            onTap: tappable ? () => widget.onTapNode(node) : null,
          ),
        ),
      ),
    );
  }
}

/// Golay par lagne wala kaala premium card — field ka logo + naam,
/// depth ke hisaab se kaale wash ki parat upar.
class _SphereCard extends StatelessWidget {
  final RoadmapNode node;
  final double wash;
  final VoidCallback? onTap;
  final bool en;

  const _SphereCard(
      {required this.node, required this.wash, this.onTap, this.en = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder, width: 1.5),
        boxShadow: [
          // Aage wale cards par halki aqua kinari-glow (water accent).
          if (wash < 0.35)
            BoxShadow(
              color: AppColors.aquaLight.withOpacity(0.22),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          const BoxShadow(
            color: Color(0x66000000),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: LayoutBuilder(
                builder: (context, c) => FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: c.maxWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        NodeIconBadge(node: node, size: 42),
                        const SizedBox(height: 7),
                        Text(
                          nodeName(node, en),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: AppColors.ink,
                          ),
                        ),
                        if (node.isBuilding)
                          Text(
                            en ? 'Path being built' : 'रास्ता बन रहा है',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFF59E0B),
                            ),
                          )
                        else if (node.duration != null)
                          Text(
                            node.duration!,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 10.5, color: AppColors.dim),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (wash > 0.01)
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(wash),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
