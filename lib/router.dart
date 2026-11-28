import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/providers.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/obsidian_card.dart';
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

  static const _items = [
    (AppIcons.home, 'घर'),
    (AppIcons.routes, 'रास्ते'),
    (AppIcons.myPath, 'मेरा रास्ता'),
    (AppIcons.me, 'मैं'),
  ];

  @override
  Widget build(BuildContext context) {
    final p = paletteOf(context);
    return Scaffold(
      body: shell,
      bottomNavigationBar: Container(
        color: p.bgBottom,
        child: SafeArea(
          top: false,
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: ObsidianCard.decoration(
              context,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (var i = 0; i < _items.length; i++)
                  _NavItem(
                    icon: _items[i].$1,
                    label: _items[i].$2,
                    selected: shell.currentIndex == i,
                    onTap: () => shell.goBranch(
                      i,
                      initialLocation: i == shell.currentIndex,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Floating pill bar ka ek item — chuna hua icon violet gradient gole me
/// chamakta hai (reference jaisa glow), baaki dim.
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = paletteOf(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: selected
                  ? BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.violetLight, AppColors.violetDeep],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.violet.withOpacity(0.45),
                          blurRadius: 18,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    )
                  : null,
              child: Icon(
                icon,
                size: 24,
                color: selected ? AppColors.onViolet : p.dim,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                height: 1.2,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                color: selected
                    ? (dark ? AppColors.violetLight : AppColors.violetDeep)
                    : p.dim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
