import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/data/profile.dart';
import '../../core/providers.dart';
import '../../core/widgets/obsidian_card.dart';

/// Profile chuno / banao — onboarding ka pehla kadam (v4 delta: pehle profile,
/// phir "tum kahan ho?"). Ek hi profile ho to chooser apne aap skip hota hai
/// (app seedha andar khulta hai — yah screen sirf badalne/jodne ke liye).
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  int _color = profileColors.first;
  bool _creating = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) return;
    final p = await ref.read(profilesProvider.notifier).create(name, _color);
    if (!mounted) return;
    context.go(p.stageId == null ? '/start' : '/home');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = ref.watch(profilesProvider);

    return ObsidianScaffold(
      appBar: AppBar(title: const Text('कौन पढ़ रहा है?')),
      body: ListView(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'एक ही phone पर हर बच्चे का अपना रास्ता और अपनी प्रगति — '
              'अलग-अलग, सुरक्षित, सिर्फ इसी phone पर।',
              style: theme.textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 8),
          for (final p in state.profiles)
            ObsidianCard(
              child: ListTile(
                minTileHeight: 72,
                leading: CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(p.colorValue),
                  child: Text(p.name.isNotEmpty ? p.name[0] : '?',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 20)),
                ),
                title: Text(p.name, style: theme.textTheme.titleMedium),
                subtitle: Text(stageLabel(p.stageId) ?? 'शुरुआत बाकी है'),
                trailing: state.activeId == p.id
                    ? const Chip(label: Text('चालू'))
                    : null,
                onTap: () async {
                  await ref.read(profilesProvider.notifier).switchActive(p.id);
                  if (!context.mounted) return;
                  context.go(p.stageId == null ? '/start' : '/home');
                },
              ),
            ),
          const SizedBox(height: 8),
          if (!_creating)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GradientButton(
                icon: Icons.add_rounded,
                label: state.profiles.isEmpty
                    ? 'पहला profile बनाओ'
                    : 'नया profile बनाओ',
                onPressed: () => setState(() => _creating = true),
              ),
            )
          else
            ObsidianCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('बच्चे का नाम', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameCtrl,
                      autofocus: true,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        hintText: 'जैसे — Aarav',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('रंग चुनो', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      children: [
                        for (final c in profileColors)
                          GestureDetector(
                            onTap: () => setState(() => _color = c),
                            child: CircleAvatar(
                              radius: 22,
                              backgroundColor: Color(c),
                              child: _color == c
                                  ? const Icon(Icons.check,
                                      color: Colors.white)
                                  : null,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    GradientButton(
                      label: 'Profile बनाओ',
                      onPressed: _create,
                    ),
                    TextButton(
                      onPressed: () => setState(() => _creating = false),
                      child: const Text('रद्द करो'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
