
import 'package:go_router/go_router.dart';

import 'screens/signup_page.dart';
import 'screens/home_tabs.dart';
import 'screens/course_detail_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) {
        return const SignupPage();
      },
    ),

    GoRoute(
      path: '/',
      builder: (context, state) {
        final userName = state.extra as String? ?? 'Guest';

        return HomeTabs(userName: userName);
      },
    ),

    GoRoute(
      path: '/courses/:id',
      builder: (context, state) {
        final courseId = state.pathParameters['id']!;

        return CourseDetailPage(courseId: courseId);
      },
    ),
  ],
);
