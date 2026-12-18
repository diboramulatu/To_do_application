import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/task.dart';
import 'task_provider.dart';

// Full-page form. No taskId = new task. With taskId = edit that task.
class TaskFormScreen extends ConsumerStatefulWidget {
  const TaskFormScreen({super.key, this.taskId});
  final int? taskId;

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController title;
  late final TextEditingController description;
  Task? task;
  DateTime? dueDate;

  @override
  void initState() {
    super.initState();
    if (widget.taskId != null) {
      final matches = ref
          .read(taskProvider)
          .where((item) => item.id == widget.taskId);
      if (matches.isNotEmpty) task = matches.first;
    }
    title = TextEditingController(text: task?.title ?? '');
    description = TextEditingController(text: task?.description ?? '');
    dueDate = task?.dueDate;
  }

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: dueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (!mounted) return;

    if (picked != null) {
      setState(() => dueDate = picked);
    }
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final notifier = ref.read(taskProvider.notifier);
    if (task == null) {
      notifier.add(title.text.trim(), description.text.trim(), dueDate);
    } else {
      notifier.edit(task!, title.text.trim(), description.text.trim(), dueDate);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.taskId != null && task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Edit Task')),
        body: const Center(child: Text('Task not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(task == null ? 'New Task' : 'Edit Task')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: title,
                autofocus: true,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Please enter a title'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: description,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: pickDate,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Due date (optional)',
                    border: const OutlineInputBorder(),
                    suffixIcon: dueDate == null
                        ? const Icon(Icons.calendar_today)
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            tooltip: 'Remove due date',
                            onPressed: () => setState(() => dueDate = null),
                          ),
                  ),
                  child: Text(
                    dueDate == null
                        ? 'No due date'
                        : MaterialLocalizations.of(context)
                              .formatMediumDate(dueDate!),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: save,
                  icon: const Icon(Icons.save),
                  label: const Text('Save Task'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
