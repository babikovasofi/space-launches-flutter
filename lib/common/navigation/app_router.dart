import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:space_launches/common/layout/adaptive_shell.dart';
import 'package:space_launches/common/widgets/app_scaffold.dart';
import 'package:space_launches/features/launch/presentation/view/agency_screen.dart';
import 'package:space_launches/features/launch/presentation/view/favorites_screen.dart';
import 'package:space_launches/features/launch/presentation/view/launch_detail_screen.dart';
import 'package:space_launches/features/launch/presentation/view/launch_home_screen.dart';
import 'package:space_launches/features/launch/presentation/view/pad_screen.dart';
import 'package:space_launches/l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const String list = '/';
  static const String favorites = '/favorites';

  static String launch(String id) => '/launch/$id';

  static String agency(String launchId, int id) =>
      '/launch/$launchId/agency/$id';

  static String pad(String launchId, int id) => '/launch/$launchId/pad/$id';
}

abstract final class AppRouter {
  static const Duration _transition = Duration(milliseconds: 300);

  static final GoRouter router = _create();

  static GoRouter _create() {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    return GoRouter(
      initialLocation: AppRoutes.list,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AdaptiveShell(
            isRoot: state.uri.path == AppRoutes.list,
            child: child,
          ),
          routes: [
            GoRoute(
              path: AppRoutes.list,
              builder: (context, state) => const LaunchHomeScreen(),
              routes: [
                GoRoute(
                  path: 'favorites',
                  builder: (context, state) => const FavoritesScreen(),
                ),
                GoRoute(
                  path: 'launch/:id',
                  pageBuilder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return _page(
                      state,
                      LaunchDetailScreen(key: ValueKey(id), id: id),
                    );
                  },
                  routes: [
                    GoRoute(
                      path: 'agency/:agencyId',
                      pageBuilder: (context, state) {
                        final id = int.tryParse(
                          state.pathParameters['agencyId']!,
                        );
                        return _page(
                          state,
                          id == null
                              ? const _NotFoundScreen()
                              : AgencyScreen(id: id),
                        );
                      },
                    ),
                    GoRoute(
                      path: 'pad/:padId',
                      pageBuilder: (context, state) {
                        final id = int.tryParse(
                          state.pathParameters['padId']!,
                        );
                        return _page(
                          state,
                          id == null
                              ? const _NotFoundScreen()
                              : PadScreen(id: id),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _NotFoundScreen(),
    );
  }

  static Page<void> _page(GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: _transition,
      reverseTransitionDuration: _transition,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = animation.drive(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: SlideTransition(
            position: Tween(
              begin: Offset.zero,
              end: const Offset(-0.3, 0),
            ).animate(secondaryAnimation),
            child: FadeTransition(opacity: curved, child: child),
          ),
        );
      },
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(child: Text(AppLocalizations.of(context).pageNotFound)),
    );
  }
}
