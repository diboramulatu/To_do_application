import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/task_provider.dart';
import '../widgets/task_form.dart';

class TaskDetailsScreen extends ConsumerWidget {
  const TaskDetailsScreen({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider).where((task) => task.id == id);
    if (tasks.isEmpty) {
      return Scaffold(appBar: AppBar(title: const Text('Task Details')),
        body: const Center(child: Text('Task not found')));
    }
    final task = tasks.first;
    return Scaffold(
      appBar: AppBar(title: const Text('Task Details'), actions: [
        IconButton(icon: const Icon(Icons.edit), tooltip: 'Edit task',
          onPressed: () => showDialog<void>(context: context, builder: (context) =>
            TaskForm(task: task, onSave: (title, description) =>
              ref.read(taskProvider.notifier).edit(task, title, description)))),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(task.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Text(task.description.isEmpty ? 'No description' : task.description),
        const SizedBox(height: 16),
        Text(task.isDone ? 'Completed' : 'Not completed'),
      ]),
    );
  }
}
