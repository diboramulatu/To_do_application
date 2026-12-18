import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'task_provider.dart';
import 'widgets/empty_state.dart';
import 'widgets/task_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    final actions = ref.read(taskProvider.notifier);
    final isDark = ref.watch(darkModeProvider);
    final doneCount = tasks.where((task) => task.isDone).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'To Do',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Change theme',
            onPressed: () =>
                ref.read(darkModeProvider.notifier).state = !isDark,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('$doneCount of ${tasks.length} completed'),
            ),
          ),
        ),
      ),
      body: tasks.isEmpty
          ? const EmptyState()
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskTile(
                  key: ValueKey(task.id),
                  task: task,
                  onOpen: () => context.push('/task/${task.id}'),
                  onToggle: () => actions.toggle(task),
                  onDelete: () {
                    final position = ref
                        .read(taskProvider)
                        .indexWhere((item) => item.id == task.id);
                    if (position < 0) return;
                    actions.delete(task);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          persist: false,
                          duration: const Duration(seconds: 5),
                          content: const Text('Task deleted'),
                          action: SnackBarAction(
                            label: 'Undo',
                            onPressed: () => actions.restore(task, position),
                          ),
                        ),
                      );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add task',
        onPressed: () => context.push('/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
