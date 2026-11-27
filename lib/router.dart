import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/providers.dart';
import 'core/theme/app_theme.dart';
import 'features/career/career_screen.dart';
import 'features/home/home_screen.dart';
import 'features/me/me_screen.dart';
import 'features/my_path/my_path_screen.dart';
import 'features/onboarding/stage_screen.dart';
import 'features/parent_mode/samjhao_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/tree/tree_screen.dart';
import 'features/trust/trust_screen.dart';

/// Routing (v4 §13): go_router, 4-tab shell.
/// Niyam: koi profile nahi → pehle profile (delta: onboarding kram —
/// pehle profile, phir "tum kahan ho?").
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(profilesProvider, (_, __) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) {
      final ps = ref.read(profilesProvider);
      if (!ps.loaded) return null;
      final loc = state.matchedLocation;
      if (ps.profiles.isEmpty && loc != '/profile') return '/profile';
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/raaste',
              builder: (context, state) => const TreeScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/mera-raasta',
              builder: (context, state) => const MyPathScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/me',
              builder: (context, state) => const MeScreen(),
            ),
          ]),
        ],
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/start',
        builder: (context, state) => const StageScreen(),
      ),
      GoRoute(
        path: '/career/:id',
        builder: (context, state) => CareerScreen(
          careerId: state.pathParameters['id']!,
          fromCourseId: state.uri.queryParameters['from'],
        ),
      ),
      GoRoute(
        path: '/samjhao/:id',
        builder: (context, state) => SamjhaoScreen(
          careerId: state.pathParameters['id']!,
          fromCourseId: state.uri.queryParameters['from'],
        ),
      ),
      GoRoute(
        path: '/trust',
        builder: (context, state) => const TrustScreen(),
      ),
    ],
  );
});

class AppShell extends StatelessWidget {
  final StatefulNavigationShell shell;
  const AppShell({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(
          i,
          initialLocation: i == shell.currentIndex,
        ),
        destinations: const [
          NavigationDestination(icon: Icon(AppIcons.home), label: 'घर'),
          NavigationDestination(icon: Icon(AppIcons.routes), label: 'रास्ते'),
          NavigationDestination(icon: Icon(AppIcons.myPath), label: 'मेरा रास्ता'),
          NavigationDestination(icon: Icon(AppIcons.me), label: 'मैं'),
        ],
      ),
    );
  }
}
