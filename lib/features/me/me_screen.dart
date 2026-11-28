import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/i18n/strings.dart';
import '../../core/backup.dart';
import '../../core/file_bridge.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/water_card.dart';

/// "Main" tab: meri jankari, **bhasha badalna** (poora app badal jata hai),
/// mera goal, profiles, charan, bharosa.
class MeScreen extends ConsumerWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(stringsProvider);
    final en = s.en;
    final state = ref.watch(profilesProvider);
    final active = state.active;
    final seed = ref.watch(seedDataProvider).value;
    final lang = ref.watch(languageProvider) ?? AppLang.hi;
    final goalId = ref.watch(goalProvider);
    final catalog = ref.watch(catalogProvider).value;
    final goal = (goalId != null && catalog != null)
        ? catalog.byId(goalId)
        : null;

    return WaterScaffold(
      appBar: AppBar(title: Text(s.tabMe)),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        children: [
          if (active != null)
            WaterCard(
              child: ListTile(
                minTileHeight: 72,
                leading: CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(active.colorValue),
                  child: Text(active.name.isNotEmpty ? active.name[0] : '?',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w700)),
                ),
                title: Text(active.name, style: theme.textTheme.titleMedium),
                subtitle: Text(stageLabelFor(active.stageId, en) ??
                    (en ? 'Class not chosen' : 'Class नहीं चुनी')),
              ),
            ),
          // --- Bhasha ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(s.language, style: theme.textTheme.titleMedium),
          ),
          WaterCard(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ChoiceChip(
                        label: const Text('हिन्दी'),
                        selected: lang == AppLang.hi,
                        onSelected: (_) => ref
                            .read(languageProvider.notifier)
                            .setLang(AppLang.hi),
                      ),
                      const SizedBox(width: 10),
                      ChoiceChip(
                        label: const Text('English'),
                        selected: lang == AppLang.en,
                        onSelected: (_) => ref
                            .read(languageProvider.notifier)
                            .setLang(AppLang.en),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(s.changeLanguageNote,
                      style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ),
          // --- Mera Goal ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(s.myGoal, style: theme.textTheme.titleMedium),
          ),
          WaterCard(
            child: goal == null
                ? Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(s.noGoalYet,
                        style: theme.textTheme.bodyMedium),
                  )
                : ListTile(
                    minTileHeight: 64,
                    leading: const Icon(AppIcons.goal,
                        color: AppColors.aquaDeep, size: 30),
                    title: Text(goal.name(en)),
                    trailing: TextButton(
                      onPressed: () =>
                          ref.read(goalProvider.notifier).clearGoal(),
                      child: Text(s.removeGoal),
                    ),
                    onTap: () => context.push('/roadmap/${goal.id}'),
                  ),
          ),
          // --- Profiles ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(en ? 'Profiles — one phone, many children' : 'Profiles — एक phone, कई बच्चे',
                style: theme.textTheme.titleMedium),
          ),
          for (final p in state.profiles)
            WaterCard(
              child: ListTile(
                minTileHeight: 60,
                leading: CircleAvatar(backgroundColor: Color(p.colorValue)),
                title: Text(p.name),
                subtitle: Text(stageLabelFor(p.stageId, en) ?? ''),
                trailing: state.activeId == p.id
                    ? Chip(label: Text(en ? 'Active' : 'चालू'))
                    : Text(en ? 'Switch' : 'बदलो'),
                onTap: () =>
                    ref.read(profilesProvider.notifier).switchActive(p.id),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.add_rounded),
              label: Text(en ? 'Add a new profile' : 'नया profile जोड़ो'),
              onPressed: () => context.push('/profile'),
            ),
          ),
          const Divider(height: 24),
          WaterCard(
            child: ListTile(
              minTileHeight: 60,
              leading: const Icon(Icons.stairs_rounded),
              title: Text(en ? 'Change my class/stage' : 'मेरा चरण बदलो'),
              subtitle: Text(stageLabelFor(active?.stageId, en) ??
                  (en ? 'Not chosen yet' : 'अभी नहीं चुना')),
              trailing: const Icon(Icons.arrow_forward_rounded),
              onTap: () => context.push('/start'),
            ),
          ),
          WaterCard(
            child: ListTile(
              minTileHeight: 60,
              leading: const Icon(Icons.verified_user_rounded),
              title: Text(s.trust),
              subtitle: Text(en
                  ? 'Fraud red flags, sources of information'
                  : 'ठगी के लाल झंडे, जानकारी के स्रोत'),
              trailing: const Icon(Icons.arrow_forward_rounded),
              onTap: () => context.push('/trust'),
            ),
          ),
          const _BackupCard(),
          WaterCard(
            child: ListTile(
              minTileHeight: 60,
              leading: const Icon(Icons.info_outline_rounded),
              title: Text(en ? 'About this app' : 'इस app के बारे में'),
              subtitle: Text(en
                  ? 'Raasta · data version ${seed?.dataVersion ?? '—'} · fully offline, no account'
                  : 'Raasta · डेटा संस्करण ${seed?.dataVersion ?? '—'} · पूरी तरह ऑफ़लाइन, कोई account नहीं'),
            ),
          ),
        ],
      ),
    );
  }
}


/// Backup — export (share sheet se file) / import (file chun kar).
/// Internet nahi: file native pul se aati-jaati hai.
class _BackupCard extends ConsumerStatefulWidget {
  const _BackupCard();

  @override
  ConsumerState<_BackupCard> createState() => _BackupCardState();
}

class _BackupCardState extends ConsumerState<_BackupCard> {
  bool _busy = false;

  Future<void> _export() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final svc = BackupService(ref.read(databaseProvider));
      final f = await svc.exportToFile();
      await FileBridge.shareFile(f.path, text: 'Raasta backup');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ref.read(stringsProvider).backupDone)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    if (_busy) return;
    final path = await FileBridge.pickFile();
    if (path == null) return;
    setState(() => _busy = true);
    try {
      final svc = BackupService(ref.read(databaseProvider));
      final ok = await svc.importFromFile(File(path));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(ok
                  ? ref.read(stringsProvider).backupRestored
                  : ref.read(stringsProvider).backupFailed)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return WaterCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.backup_rounded, color: AppColors.aquaDeep),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(s.backupTitle,
                      style: Theme.of(context).textTheme.titleMedium),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(s.backupSub, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : _export,
                    icon: const Icon(Icons.upload_file_rounded, size: 18),
                    label: Text(s.backupExport),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : _import,
                    icon: const Icon(Icons.file_download_rounded, size: 18),
                    label: Text(s.backupImport),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
