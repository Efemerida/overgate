import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:overgate/ui/components/appbar/main_application_appbar.dart';
import 'package:overgate/ui/components/bottom_bars/animated_bottom_navigation_bar.dart';
import 'package:overgate/ui/pages/camera_page.dart';
import 'package:overgate/ui/pages/history_page.dart';
import 'package:overgate/ui/pages/main_page.dart';
import 'package:overgate/ui/pages/profile_page.dart';
import 'package:overgate/ui/pages/settings_page.dart';


Page<dynamic> Function(BuildContext, GoRouterState) _getPageBuilder(
    Widget child,
    ) {
  return (context, state) => NoTransitionPage(
    child: child,
  );
}

final GoRouter router = GoRouter(
  initialLocation: '/home',
  routes: [
    // GoRoute(path: '/init',
    //     pageBuilder: _getPageBuilder(InitPage())),
    // GoRoute(path: '/auth',
    //     pageBuilder: _getPageBuilder(AuthPage())),
    ShellRoute(
      builder: (context, state, child) {
        return Scaffold(
          appBar: MainApplicationAppbar(),
          body: child,
          bottomNavigationBar: AnimatedBottomNavigationBar(),
        );
      },
      routes: [
        GoRoute(path: '/home', pageBuilder: _getPageBuilder(MainPage())),
        GoRoute(path: '/profile', pageBuilder: _getPageBuilder(ProfilePage())),
        GoRoute(path: '/history', pageBuilder: _getPageBuilder(HistoryPage())),
        GoRoute(path: '/settings', pageBuilder: _getPageBuilder(SettingsPage())),
        // GoRoute(
        //   path: '/quizzes',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final isBackButton = extra?['isBackButton'] as bool? ?? true;
        //
        //     return _getPageBuilder(
        //       QuizzesPage(
        //         isBackButton: isBackButton,
        //       ),
        //     )(context, state);
        //   },
        // ),
        //
        // GoRoute(
        //   path: '/favorites',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final isBackButton = extra?['isBackButton'] as bool? ?? true;
        //
        //     return _getPageBuilder(
        //       FavoritesPage(
        //         isBackButton: isBackButton,
        //       ),
        //     )(context, state);
        //   },
        // ),
        // GoRoute(
        //   path: '/profile',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final isBackButton = extra?['isBackButton'] as bool? ?? true;
        //
        //     return _getPageBuilder(
        //       ProfilePage(
        //         isBackButton: isBackButton,
        //       ),
        //     )(context, state);
        //   },
        // ),
        //
        //
        // GoRoute(path: '/menu', pageBuilder: _getPageBuilder(MenuPage())),
        // GoRoute(
        //   path: '/contactUs',
        //   pageBuilder: _getPageBuilder(ContactUsPage()),
        // ),
        // GoRoute(
        //   path: '/historyMuseum',
        //   pageBuilder: _getPageBuilder(HistoryPage()),
        // ),
        // GoRoute(
        //   path: '/chronology',
        //   pageBuilder: _getPageBuilder(ChronologyEventsPage()),
        // ),
        // GoRoute(
        //   path: '/registrationHero',
        //   pageBuilder: _getPageBuilder(RegistrationHeroPage()),
        // ),
        // GoRoute(
        //   path: '/announcementsEvents',
        //   pageBuilder: _getPageBuilder(AnnouncementsEventsPage()),
        // ),
        // GoRoute(
        //   path: '/announcementsTypeEvents',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final headerText = extra?['headerText'] as String? ?? '';
        //     final events = extra?['events'] as List<MuseumEvent>? ?? [];
        //
        //     return _getPageBuilder(
        //       AnnouncementsEventsTypePage(
        //         headerText: headerText,
        //         events: events,
        //       ),
        //     )(context, state);
        //   },
        // ),
        // GoRoute(
        //   path: '/event',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final event = extra?['event'] as MuseumEvent;
        //
        //     return _getPageBuilder(
        //       EventPage(
        //           event: event
        //       ),
        //     )(context, state);
        //   },
        // ),
        //
        // GoRoute(
        //   path: '/registrationEvent',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final data = extra?['event'];
        //     MuseumEvent? event;
        //     if(data!=null){
        //       event = data;
        //     }
        //
        //     return _getPageBuilder(
        //       RegistrationEventPage(
        //           event: event
        //       ),
        //     )(context, state);
        //   },
        // ),
        // GoRoute(
        //   path: '/quiz',
        //   pageBuilder: (context, state) {
        //     final extra = state.extra as Map<String, dynamic>?;
        //     final quiz = extra?['quiz'] as Quiz;
        //     return _getPageBuilder(
        //       QuizPage(quiz: quiz,
        //       ),
        //     )(context, state);
        //   },
        // ),
      ],
    ),
  ],
);
