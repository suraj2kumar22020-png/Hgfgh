import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/providers.dart';
import 'core/theme/app_theme.dart';
import 'router.dart';

class RaastaApp extends ConsumerWidget {
  const RaastaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Pehle khulne par bundle data DB me daalo (background me).
    ref.watch(appReadyProvider);
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Raasta',
      debugShowCheckedModeBanner: false,
      theme: buildRaastaTheme(dark: true),
      darkTheme: buildRaastaTheme(dark: true),
      // Obsidian hi app ka ekmatra roop hai — system light mode par bhi
      // yahi dikhega, taaki kahin purana teal look na bache.
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
