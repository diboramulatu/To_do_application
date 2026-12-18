import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/tasks/presentation/task_provider.dart';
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

class TodoApp extends ConsumerWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'To-Do App',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      themeMode: ref.watch(darkModeProvider) ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
    );
  }
}
