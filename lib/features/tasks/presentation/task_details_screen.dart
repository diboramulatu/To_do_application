import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'task_provider.dart';

class TaskDetailsScreen extends ConsumerWidget {
  const TaskDetailsScreen({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider).where((task) => task.id == id);
    if (tasks.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task Details')),
        body: const Center(child: Text('Task not found')),
      );
    }
    final task = tasks.first;
    final notifier = ref.read(taskProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Task Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: Icon(
                task.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              ),
              title: const Text('Title'),
              subtitle: Text(
                task.title,
                style: TextStyle(
                  decoration: task.isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              trailing: Text(task.isDone ? 'Completed' : 'Not completed'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notes),
              title: const Text('Description'),
              subtitle: Text(
                task.description.isEmpty ? 'No description' : task.description,
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event),
              title: const Text('Due date'),
              subtitle: Text(
                task.dueDate == null
                    ? 'No due date'
                    : MaterialLocalizations.of(context)
                          .formatFullDate(task.dueDate!),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    final position = ref
                        .read(taskProvider)
                        .indexWhere((item) => item.id == task.id);
                    final messenger = ScaffoldMessenger.of(context);
                    context.pop();
                    notifier.delete(task);
                    messenger
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          persist: false,
                          duration: const Duration(seconds: 5),
                          content: const Text('Task deleted'),
                          action: SnackBarAction(
                            label: 'Undo',
                            onPressed: () => notifier.restore(task, position),
                          ),
                        ),
                      );
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/task/${task.id}/edit'),
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => notifier.toggle(task),
            icon: Icon(task.isDone ? Icons.undo : Icons.check),
            label: Text(
              task.isDone ? 'Mark as not completed' : 'Mark as completed',
            ),
          ),
        ],
      ),
    );
  }
}
