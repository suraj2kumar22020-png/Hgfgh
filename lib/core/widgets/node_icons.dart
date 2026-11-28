import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../data/node.dart';
import '../theme/app_theme.dart';

/// Har field/raaste ki apni pehchan — ek icon aur ek rang.
/// User ka order: har option ke card par us field ka apna logo dikhe,
/// card par click karte hi uska poora roadmap khule (woh pehle se hai).
/// Icons ek hi set se (AppIcons / Material), har family ka apna rang.
class NodeVisual {
  final IconData icon;
  final Color color;
  const NodeVisual(this.icon, this.color);
}

/// Node id par based pehchan. Pehle parivaar (prefix) ke niyam,
/// phir khaas ids, aakhir me type ke hisaab se saaf default.
NodeVisual visualForNode(RoadmapNode node) {
  final id = node.id;

  // --- Parivaar (prefix) niyam: kadam bhi usi field ka logo lenge ---
  if (id == 'path.ca' || id == 'career.ca' || id.startsWith('ca.')) {
    return const NodeVisual(AppIcons.calculator, Color(0xFF047857));
  }
  if (id == 'path.mbbs' || id == 'career.doctor' || id.startsWith('mbbs.')) {
    return const NodeVisual(AppIcons.heartPulse, Color(0xFFDC2626));
  }
  if (id == 'path.iti_electrician' ||
      id == 'career.electrician' ||
      id.startsWith('iti.')) {
    return const NodeVisual(AppIcons.bolt, Color(0xFFCA8A04));
  }

  // --- Khaas ids ---
  switch (id) {
    case 'root':
      return const NodeVisual(AppIcons.routes, AppColors.teal);
    case 'after10':
    case 'after12':
      return const NodeVisual(AppIcons.course, AppColors.teal);
    case 'after_grad':
      return const NodeVisual(AppIcons.premium, AppColors.teal);
    case 'no_degree':
      return const NodeVisual(AppIcons.wrench, Color(0xFFEA580C));
    case 'govt_jobs':
      return const NodeVisual(AppIcons.bank, Color(0xFF16A34A));
    case 'a10.science':
      return const NodeVisual(AppIcons.flask, Color(0xFF2563EB));
    case 'a10.sci.pcm':
    case 'a12.pcm':
    case 'path.btech':
    case 'path.btech_lateral':
      return const NodeVisual(AppIcons.gear, Color(0xFF4F46E5));
    case 'a10.sci.pcb':
    case 'a12.pcb':
      return const NodeVisual(AppIcons.biotech, Color(0xFF059669));
    case 'a10.sci.pcmb':
      return const NodeVisual(AppIcons.flask, Color(0xFF2563EB));
    case 'a10.commerce':
    case 'a12.commerce':
      return const NodeVisual(AppIcons.chart, Color(0xFFD97706));
    case 'a10.arts':
    case 'a12.arts':
      return const NodeVisual(AppIcons.palette, Color(0xFFDB2777));
    case 'a12.anystream':
      return const NodeVisual(AppIcons.choice, Color(0xFF64748B));
    case 'a10.diploma':
    case 'career.diploma_job':
      return const NodeVisual(AppIcons.machine, Color(0xFF0891B2));
    case 'a10.iti':
      return const NodeVisual(AppIcons.tools, Color(0xFFC2410C));
    case 'a10.paramedical':
      return const NodeVisual(AppIcons.medical, Color(0xFF0D9488));
    case 'a10.apprentice':
      return const NodeVisual(AppIcons.building, Color(0xFFA16207));
    case 'a10.skillcourses':
      return const NodeVisual(AppIcons.blocks, Color(0xFF8B5CF6));
    case 'a10.nios':
      return const NodeVisual(AppIcons.book, Color(0xFF64748B));
    case 'a10.sports':
      return const NodeVisual(AppIcons.sports, Color(0xFF65A30D));
    case 'path.nda':
      return const NodeVisual(AppIcons.defence, Color(0xFF4D7C0F));
    case 'path.bca':
      return const NodeVisual(AppIcons.code, Color(0xFF0284C7));
    case 'path.law':
      return const NodeVisual(AppIcons.scales, Color(0xFF7C3AED));
    case 'path.upsc':
      return const NodeVisual(AppIcons.gavel, Color(0xFF9F1239));
    case 'path.bcom_govt':
      return const NodeVisual(AppIcons.bank, Color(0xFF16A34A));
    case 'path.bba_mba':
      return const NodeVisual(AppIcons.briefcase, Color(0xFF92400E));
    case 'path.govt12':
      return const NodeVisual(AppIcons.factCheck, AppColors.teal);
    case 'path.design':
      return const NodeVisual(AppIcons.designPen, Color(0xFFC026D3));
    case 'path.bds':
      return const NodeVisual(AppIcons.medical, Color(0xFF0D9488));
    case 'path.nursing':
      return const NodeVisual(AppIcons.heartPulse, Color(0xFFDB2777));
    case 'path.bpharm':
      return const NodeVisual(AppIcons.meds, Color(0xFF059669));
    case 'path.cs':
      return const NodeVisual(AppIcons.briefcase, Color(0xFF1D4ED8));
    case 'path.cma':
      return const NodeVisual(AppIcons.calculator, Color(0xFF0F766E));
    case 'path.iiser':
    case 'path.physics':
      return const NodeVisual(AppIcons.flask, Color(0xFF2563EB));
    case 'path.psychology':
      return const NodeVisual(AppIcons.mind, Color(0xFF9333EA));
    case 'path.polsci':
      return const NodeVisual(AppIcons.bank, Color(0xFFB45309));
    case 'path.ballb':
      return const NodeVisual(AppIcons.scales, Color(0xFF7C3AED));
    case 'path.bdes':
      return const NodeVisual(AppIcons.designPen, Color(0xFFC026D3));
    case 'path.journalism':
      return const NodeVisual(AppIcons.news, Color(0xFFC2410C));
    case 'path.sscgd':
      return const NodeVisual(AppIcons.defence, Color(0xFF4D7C0F));
    case 'path.fitter':
      return const NodeVisual(AppIcons.machine, Color(0xFF0891B2));
    case 'path.welder':
      return const NodeVisual(AppIcons.tools, Color(0xFFEA580C));
    case 'path.bscag':
    case 'path.dairy':
      return const NodeVisual(AppIcons.agri, Color(0xFF16A34A));
    case 'path.deled':
    case 'path.bed':
      return const NodeVisual(AppIcons.book, Color(0xFFCA8A04));
    case 'path.pilot':
      return const NodeVisual(AppIcons.flight, Color(0xFF0284C7));
  }

  // --- Default: type ke hisaab se ---
  return switch (node.type) {
    NodeType.choice => const NodeVisual(AppIcons.choice, AppColors.teal),
    NodeType.course => const NodeVisual(AppIcons.course, Color(0xFF2563EB)),
    NodeType.step => const NodeVisual(AppIcons.step, Color(0xFF64748B)),
    NodeType.exam => const NodeVisual(AppIcons.exam, AppColors.haldi),
    NodeType.career => const NodeVisual(AppIcons.career, AppColors.success),
  };
}

/// Catalog field ki pehchan — roadmap taiyaar ho to us path node ka
/// logo/rang, warna category ke hisaab se saaf default.
NodeVisual visualForCatalogField(CatalogField f) {
  if (f.pathId != null) {
    return visualForNode(RoadmapNode(
      id: f.pathId!,
      type: NodeType.course,
      stateSensitive: false,
      status: NodeStatus.live,
    ));
  }
  return switch (f.categoryEn) {
    'Engineering & Technology' =>
      const NodeVisual(AppIcons.gear, Color(0xFF4F46E5)),
    'Medical & Health' => const NodeVisual(AppIcons.medical, Color(0xFF0D9488)),
    'Commerce & Finance' => const NodeVisual(AppIcons.chart, Color(0xFFD97706)),
    'Science & Research' => const NodeVisual(AppIcons.flask, Color(0xFF2563EB)),
    'Law, Design, Media & Creative' =>
      const NodeVisual(AppIcons.designPen, Color(0xFFC026D3)),
    'Defence, Government & Public Services' =>
      const NodeVisual(AppIcons.bank, Color(0xFF16A34A)),
    'ITI, Vocational & Skill Trades' =>
      const NodeVisual(AppIcons.tools, Color(0xFFC2410C)),
    'Agriculture & Allied' => const NodeVisual(AppIcons.agri, Color(0xFF16A34A)),
    'Education, Sports & Others' =>
      const NodeVisual(AppIcons.book, Color(0xFFCA8A04)),
    _ => const NodeVisual(AppIcons.palette, Color(0xFFDB2777)),
  };
}

/// Field ka rangila logo-badge (catalog cards ke liye).
class FieldIconBadge extends StatelessWidget {
  final CatalogField field;
  final double size;
  const FieldIconBadge({super.key, required this.field, this.size = 52});

  @override
  Widget build(BuildContext context) {
    final v = visualForCatalogField(field);
    final radius = BorderRadius.circular(size * 0.32);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(v.color, Colors.white, 0.30)!,
            v.color,
            Color.lerp(v.color, Colors.black, 0.28)!,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.35), width: 1),
        boxShadow: [
          BoxShadow(
            color: v.color.withOpacity(0.38),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Glass ki chamak — upar ki safed sheen.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.38),
                    Colors.white.withOpacity(0.0),
                  ],
                  stops: const [0.0, 0.55],
                ),
              ),
            ),
          ),
          Center(child: Icon(v.icon, color: Colors.white, size: size * 0.54)),
        ],
      ),
    );
  }
}

/// Bada, rang-biranga logo-badge — card ke aage ki pehchan.
/// Dark mode me icon ke peeche halki glow (premium feel),
/// light mode me naram si parchhaai. Icon hamesha safed, rangile
/// gradient par — har screen par ek jaisa dikhe.
class NodeIconBadge extends StatelessWidget {
  final RoadmapNode node;
  final double size;
  const NodeIconBadge({super.key, required this.node, this.size = 56});

  @override
  Widget build(BuildContext context) {
    final v = visualForNode(node);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(size * 0.32);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(v.color, Colors.white, 0.30)!,
            v.color,
            Color.lerp(v.color, Colors.black, 0.28)!,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.35), width: 1),
        boxShadow: [
          BoxShadow(
            color: v.color.withOpacity(dark ? 0.50 : 0.38),
            blurRadius: dark ? 18 : 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.38),
                    Colors.white.withOpacity(0.0),
                  ],
                  stops: const [0.0, 0.55],
                ),
              ),
            ),
          ),
          Center(child: Icon(v.icon, color: Colors.white, size: size * 0.54)),
        ],
      ),
    );
  }
}
