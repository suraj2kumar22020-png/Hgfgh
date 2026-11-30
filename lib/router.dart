import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/providers.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/water_card.dart';
import 'features/career/career_screen.dart';
import 'features/compare/compare_screen.dart';
import 'features/progress/progress_card_screen.dart';
import 'features/daily/daily_screen.dart';
import 'features/study/study_plan_screen.dart';
import 'features/home/home_screen.dart';
import 'features/me/me_screen.dart';
import 'features/my_path/my_path_screen.dart';
import 'features/onboarding/language_screen.dart';
import 'features/onboarding/stage_screen.dart';
import 'features/onboarding/welcome_screen.dart';
import 'features/parent_mode/samjhao_screen.dart';
import 'features/roadmap/roadmap_screen.dart';
import 'features/tree/tree_screen.dart';
import 'features/trust/trust_screen.dart';

/// Routing: pehle **bhasha** (sabse pehli screen), phir **Welcome**
/// (naam + class), phir 4-tab shell. Roadmap seedha field id se khulta hai.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(profilesProvider, (_, __) => refresh.value++);
  ref.listen(languageProvider, (_, __) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) {
      final ps = ref.read(profilesProvider);
      if (!ps.loaded) return null;
      final lang = ref.read(languageProvider);
      final loc = state.matchedLocation;
      // 1) Bhasha sabse pehle.
      if (lang == null) return loc == '/language' ? null : '/language';
      if (loc == '/language') {
        return ps.profiles.isEmpty ? '/welcome' : '/home';
      }
      // 2) Phir Welcome (profile) — naam + class.
      if (ps.profiles.isEmpty) {
        return loc == '/welcome' ? null : '/welcome';
      }
      if (loc == '/welcome') return '/home';
      return null;
    },
    routes: [
      GoRoute(
        path: '/language',
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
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
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/aaj',
              builder: (context, state) => const DailyScreen(),
            ),
          ]),
        ],
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/start',
        builder: (context, state) => const StageScreen(),
      ),
      GoRoute(
        path: '/roadmap/:fieldId',
        builder: (context, state) =>
            RoadmapScreen(fieldId: state.pathParameters['fieldId']!),
      ),
      GoRoute(
        path: '/padhai/:fieldId',
        builder: (context, state) =>
            StudyPlanScreen(fieldId: state.pathParameters['fieldId']!),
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
        path: '/compare',
        builder: (context, state) => const CompareScreen(),
      ),
      GoRoute(
        path: '/progress',
        builder: (context, state) => const ProgressCardScreen(),
      ),
      GoRoute(
        path: '/trust',
        builder: (context, state) => const TrustScreen(),
      ),
    ],
  );
});

class AppShell extends ConsumerWidget {
  final StatefulNavigationShell shell;
  const AppShell({super.key, required this.shell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteOf(context);
    final s = ref.watch(stringsProvider);
    final items = <(IconData, String, int)>[
      (AppIcons.home, s.tabHome, 0),
      (AppIcons.routes, s.tabPaths, 1),
      (AppIcons.myPath, s.tabMyPath, 2),
      (AppIcons.calendar, s.tabAaj, 4),
      (AppIcons.me, s.tabMe, 3),
    ];
    return Scaffold(
      body: shell,
      bottomNavigationBar: Container(
        color: p.bgBottom,
        child: SafeArea(
          top: false,
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: WaterCard.decoration(
              context,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              children: [
                for (final item in items)
                  Expanded(
                    child: _NavItem(
                      icon: item.$1,
                      label: item.$2,
                      selected: shell.currentIndex == item.$3,
                      onTap: () => shell.goBranch(
                        item.$3,
                        initialLocation: item.$3 == shell.currentIndex,
                      ),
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

/// Floating gloss pill bar ka ek item — chuna hua icon preview page
/// jaisi gloss gole (halki fill + grey rim) me aata hai, label slate
/// bold; baaki slate halke vajan me.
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: selected
                  ? BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.white, AppColors.fillBottom],
                      ),
                      border: Border.all(color: AppColors.rim, width: 2),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.softShadow2,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    )
                  : null,
              child: Icon(
                icon,
                size: 24,
                color: selected ? AppColors.ink : p.dim,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                height: 1.2,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                color: selected ? AppColors.ink : p.dim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
