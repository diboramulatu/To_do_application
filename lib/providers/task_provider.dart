import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task.dart';

final taskProvider = NotifierProvider<TaskList, List<Task>>(TaskList.new);
final darkModeProvider = StateProvider<bool>((ref) => false);

class TaskList extends Notifier<List<Task>> {
  int nextId = 0;

  @override
  List<Task> build() => [];

  void add(String title, String description, DateTime? dueDate) {
    state = [
      Task(
        id: nextId++,
        title: title,
        description: description,
        dueDate: dueDate,
      ),
      ...state,
    ];
  }

  void toggle(Task task) {
    state = [
      for (final item in state)
        if (item.id == task.id) item.copyWith(isDone: !item.isDone) else item,
    ];
  }

  void delete(Task task) {
    state = state.where((item) => item.id != task.id).toList();
  }

  void restore(Task task, int index) {
    if (state.any((item) => item.id == task.id)) return;
    final tasks = [...state];
    tasks.insert(index > tasks.length ? tasks.length : index, task);
    state = tasks;
  }

  void edit(Task task, String title, String description, DateTime? dueDate) {
    state = [
      for (final item in state)
        if (item.id == task.id)
          Task(
            id: item.id,
            title: title,
            description: description,
            dueDate: dueDate,
            isDone: item.isDone,
          )
        else
          item,
    ];
  }
}
