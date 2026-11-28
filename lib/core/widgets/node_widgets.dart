import 'package:flutter/material.dart';

import '../data/node.dart';
import '../data/node_text.dart';
import '../theme/app_theme.dart';

IconData iconForType(NodeType t) => switch (t) {
      NodeType.choice => AppIcons.choice,
      NodeType.course => AppIcons.course,
      NodeType.step => AppIcons.step,
      NodeType.exam => AppIcons.exam,
      NodeType.career => AppIcons.career,
    };

String costBandLabel(String? band, {bool en = false}) => switch (band) {
      'low' => en ? 'Cost: low' : 'ख़र्चा: कम',
      'medium' => en ? 'Cost: medium' : 'ख़र्चा: बीच का',
      'high' => en ? 'Cost: high' : 'ख़र्चा: ज़्यादा',
      _ => '',
    };

/// Node ke chhote chips — samay, pravesh, kam-kharcha, rajya chetaavni.
class NodeBadges extends StatelessWidget {
  final RoadmapNode node;
  final bool en;
  const NodeBadges({super.key, required this.node, this.en = false});

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[];
    void add(IconData icon, String label, {Color? fg}) {
      chips.add(Chip(
        avatar: Icon(icon, size: 16, color: fg),
        label: Text(label),
        visualDensity: VisualDensity.compact,
      ));
    }

    final dur = nodeDuration(node, en);
    if (dur != null) add(AppIcons.time, dur);
    if (node.entryMode == 'entrance') {
      add(AppIcons.exam, en ? 'Entrance exam' : 'Entrance exam है');
    } else if (node.entryMode == 'no-entrance') {
      add(AppIcons.noEntrance, en ? 'No entrance' : 'Bina entrance');
    }
    if (node.lowCost) {
      add(AppIcons.lowCost, en ? 'Low-cost path' : 'कम ख़र्चे वाला रास्ता');
    }
    if (node.stateSensitive) {
      add(AppIcons.stateWarn, en ? 'Differs by state' : 'हर राज्य में अलग',
          fg: paletteOf(context).warningText);
    }
    if (chips.isEmpty) return const SizedBox.shrink();
    return Wrap(spacing: 6, runSpacing: 4, children: chips);
  }
}

/// 'building' nodes par peela banner — jhooti ummeed nahi (v4 ka niyam).
class BuildingBanner extends StatelessWidget {
  final bool en;
  const BuildingBanner({super.key, this.en = false});

  @override
  Widget build(BuildContext context) {
    final p = paletteOf(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: p.warningBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(AppIcons.building, size: 18, color: p.warningText),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              en
                  ? 'Path being built — checked information coming soon'
                  : 'रास्ता बन रहा है — जानकारी जाँचकर जल्द आएगी',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: p.warningText),
            ),
          ),
        ],
      ),
    );
  }
}

/// Har path/career ke neeche: srot + jaanch ki taareekh (F19 bharosa parat).
class SourceFooter extends StatelessWidget {
  final RoadmapNode node;
  final bool en;
  const SourceFooter({super.key, required this.node, this.en = false});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    final parts = <String>[];
    final srcLabel = en ? 'Source' : 'जानकारी';
    if (node.sources.isNotEmpty) {
      parts.add('$srcLabel: ${node.sources.map((s) => s.publisher).join(', ')}');
    } else if (node.sourceNote != null) {
      parts.add('$srcLabel: ${node.sourceNote}');
    }
    if (node.verifiedOn != null) {
      parts.add('${en ? 'Checked' : 'जाँचा गया'}: ${node.verifiedOn}');
    }
    if (parts.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(AppIcons.shield, size: 16),
          const SizedBox(width: 6),
          Expanded(child: Text(parts.join(' · '), style: style)),
        ],
      ),
    );
  }
}
