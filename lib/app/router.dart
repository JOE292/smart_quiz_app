import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/auth_providers.dart';
import '../features/auth/loading_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/reset_password_screen.dart';
import '../features/auth/signup_screen.dart';
import '../features/auth/welcome_screen.dart';
import '../features/student/student_home_screen.dart';
import '../features/teacher/teacher_home_screen.dart';
import '../shared/models/app_user.dart';

/// Pages that people can open without logging in.
const _publicPages = {'/', '/login', '/login/reset', '/signup'};

/// All pages of the app. Put new teacher pages under `/teacher/` and new
/// student pages under `/student/`, so that each role only sees its own.
final routerProvider = Provider<GoRouter>((ref) {
  // Makes the router check `redirect` again after every login and logout.
  final sessionChanges = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => sessionChanges.value++);

  final router = GoRouter(
    initialLocation: '/loading',
    refreshListenable: sessionChanges,
    redirect: (context, state) {
      final session = ref.read(sessionProvider);
      if (!session.hasValue) return null;

      final page = state.matchedLocation;
      final user = session.value;
      if (user == null) return _publicPages.contains(page) ? null : '/';

      final home = switch (user.role) {
        UserRole.teacher => '/teacher',
        UserRole.student => '/student',
      };
      return page == home || page.startsWith('$home/') ? null : home;
    },
    routes: [
      GoRoute(
        path: '/loading',
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const WelcomeScreen(),
        routes: [
          GoRoute(
            path: 'login',
            builder: (context, state) => const LoginScreen(),
            routes: [
              GoRoute(
                path: 'reset',
                builder: (context, state) => const ResetPasswordScreen(),
              ),
            ],
          ),
          GoRoute(
            path: 'signup',
            builder: (context, state) => const SignupScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/teacher',
        builder: (context, state) => const TeacherHomeScreen(),
      ),
      GoRoute(
        path: '/student',
        builder: (context, state) => const StudentHomeScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    sessionChanges.dispose();
  });
  return router;
});
