import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/daily_providers.dart';
import '../../core/extras_providers.dart';
import '../../core/file_bridge.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// Mahine ka Progress Card — is mahine poore kadam, streak, goal
/// progress. Image bankar share ho sakta hai (native share sheet).
class ProgressCardScreen extends ConsumerStatefulWidget {
  const ProgressCardScreen({super.key});

  @override
  ConsumerState<ProgressCardScreen> createState() =>
      _ProgressCardScreenState();
}

class _ProgressCardScreenState extends ConsumerState<ProgressCardScreen> {
  final _cardKey = GlobalKey();
  bool _sharing = false;

  static const _monthsEn = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  static const _monthsHi = [
    'जनवरी', 'फ़रवरी', 'मार्च', 'अप्रैल', 'मई', 'जून',
    'जुलाई', 'अगस्त', 'सितंबर', 'अक्टूबर', 'नवंबर', 'दिसंबर'
  ];

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final boundary = _cardKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes =
          await image.toByteData(format: ui.ImageByteFormat.png);
      if (bytes == null) return;
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/raasta_progress.png');
      await f.writeAsBytes(bytes.buffer.asUint8List());
      await FileBridge.shareFile(f.path, text: 'Raasta — my progress');
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final mp = ref.watch(monthlyProgressProvider).value;
    final daily = ref.watch(dailyProvider);
    final profile = ref.watch(profilesProvider).active;
    final catalog = ref.watch(catalogProvider).value;
    final goalId = ref.watch(goalProvider);
    final goal = goalId != null ? catalog?.byId(goalId) : null;
    final now = DateTime.now();
    final monthName =
        (en ? _monthsEn : _monthsHi)[now.month - 1];

    return Scaffold(
      appBar: AppBar(title: Text(s.progressCardTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RepaintBoundary(
            key: _cardKey,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.fillTop, AppColors.fillBottom],
                ),
                border: Border.all(color: AppColors.rim, width: 2),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.softShadow,
                    blurRadius: 28,
                    offset: Offset(0, 14),
                  ),
                  BoxShadow(
                    color: AppColors.softShadow2,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text('💧', style: TextStyle(fontSize: 22)),
                        const SizedBox(width: 8),
                        Text(en ? 'Raasta' : 'रास्ता',
                            style: theme.textTheme.titleLarge?.copyWith(
                                color: AppColors.ink,
                                fontWeight: FontWeight.w800)),
                        const Spacer(),
                        Text('$monthName ${now.year}',
                            style: theme.textTheme.titleSmall
                                ?.copyWith(color: AppColors.ink)),
                      ],
                    ),
                    if (profile != null) ...[
                      const SizedBox(height: 10),
                      Text(profile.name,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: AppColors.ink)),
                    ],
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        _bigStat(
                          theme,
                          '${mp?.stepsThisMonth ?? 0}',
                          s.progressStepsDone,
                        ),
                        const SizedBox(width: 26),
                        _bigStat(
                          theme,
                          '${daily.streak}',
                          s.progressStreak,
                        ),
                      ],
                    ),
                    if (goal != null && mp != null && mp.goalTotal > 0) ...[
                      const SizedBox(height: 18),
                      Text(
                        '${s.progressGoal}: ${en ? goal.nameEn : goal.nameHi} '
                        '— ${mp.goalDone}/${mp.goalTotal} '
                        '(${(mp.goalFraction * 100).round()}%)',
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: AppColors.ink),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: mp.goalFraction,
                          minHeight: 10,
                          backgroundColor: AppColors.trackOff,
                          color: AppColors.aqua,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          WaterCard(
            onTap: _sharing ? null : _share,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.share_rounded, color: AppColors.ink),
                  const SizedBox(width: 10),
                  Text(s.shareCard, style: theme.textTheme.titleMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bigStat(ThemeData theme, String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value,
            style: theme.textTheme.displaySmall?.copyWith(
                color: AppColors.ink, fontWeight: FontWeight.w800)),
        Text(label,
            style:
                theme.textTheme.bodyMedium?.copyWith(color: AppColors.ink)),
      ],
    );
  }
}
