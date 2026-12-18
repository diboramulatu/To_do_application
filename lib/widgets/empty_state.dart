import 'package:material_ui/material_ui.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.checklist, size: 72, color: muted),
          const SizedBox(height: 12),
          const Text('No tasks yet', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text('Tap + to add your first task', style: TextStyle(color: muted)),
        ],
      ),
    );
  }
}
