import 'package:go_router/go_router.dart';

import '../features/tasks/presentation/home_screen.dart';
import '../features/tasks/presentation/task_details_screen.dart';
import '../features/tasks/presentation/task_form_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/task/:id',
      builder: (context, state) =>
          TaskDetailsScreen(id: int.parse(state.pathParameters['id']!)),
    ),
    GoRoute(path: '/add', builder: (context, state) => const TaskFormScreen()),
    GoRoute(
      path: '/task/:id/edit',
      builder: (context, state) =>
          TaskFormScreen(taskId: int.parse(state.pathParameters['id']!)),
    ),
  ],
);
