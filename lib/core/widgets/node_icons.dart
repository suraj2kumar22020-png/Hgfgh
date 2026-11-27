import 'package:flutter/material.dart';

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
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.32),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [v.color, Color.lerp(v.color, Colors.black, 0.28)!],
        ),
        boxShadow: [
          BoxShadow(
            color: v.color.withOpacity(dark ? 0.50 : 0.28),
            blurRadius: dark ? 18 : 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(v.icon, color: Colors.white, size: size * 0.54),
    );
  }
}
