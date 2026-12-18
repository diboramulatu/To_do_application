import 'package:material_ui/material_ui.dart';

import '../../domain/task.dart';

// TASK TILE: StatelessWidget. Output depends only on its arguments.
class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onOpen,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final strike = task.isDone ? TextDecoration.lineThrough : null;

    // Motion: a new task fades in and slides up once when it first appears.
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 16 * (1 - t)),
          child: child,
        ),
      ),
      child: Dismissible(
        key: ValueKey('dismiss-${task.id}'),
        direction: DismissDirection.endToStart, // swipe left to delete
        onDismissed: (_) => onDelete(),
        background: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.error,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: Icon(Icons.delete, color: scheme.onError),
        ),
        // Motion: the card fades when completed.
        child: AnimatedOpacity(
          opacity: task.isDone ? 0.55 : 1,
          duration: const Duration(milliseconds: 250),
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Checkbox(
                value: task.isDone,
                onChanged: (_) => onToggle(),
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: strike,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: task.description.isEmpty
                  ? null
                  : Text(
                      task.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(decoration: strike),
                    ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Delete',
                onPressed: onDelete,
              ),
              onTap: onOpen,
            ),
          ),
        ),
      ),
    );
  }
}
