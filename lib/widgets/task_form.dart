import 'package:material_ui/material_ui.dart';
import '../models/task.dart';

class TaskForm extends StatefulWidget {
  const TaskForm({super.key, this.task, required this.onSave});
  final Task? task;
  final void Function(String, String) onSave;

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final formKey = GlobalKey<FormState>();
  late final title = TextEditingController(text: widget.task?.title ?? '');
  late final description = TextEditingController(text: widget.task?.description ?? '');

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.task == null ? 'New Task' : 'Edit Task'),
      content: Form(key: formKey, child: SingleChildScrollView(child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(controller: title, decoration: const InputDecoration(labelText: 'Title'),
            validator: (value) => value == null || value.trim().isEmpty ? 'Please enter a title' : null),
          TextFormField(controller: description, maxLines: 4,
            decoration: const InputDecoration(labelText: 'Description (optional)')),
        ],
      ))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: () {
          if (!formKey.currentState!.validate()) return;
          widget.onSave(title.text.trim(), description.text.trim());
          Navigator.pop(context);
        }, child: const Text('Save Task')),
      ],
    );
  }
}
