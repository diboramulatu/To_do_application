class Task {
  const Task({
    required this.id,
    required this.title,
    required this.description,
    this.dueDate,
    this.isDone = false,
  });

  final int id;
  final String title;
  final String description;
  final DateTime? dueDate;
  final bool isDone;

  Task copyWith({bool? isDone}) => Task(
    id: id,
    title: title,
    description: description,
    dueDate: dueDate,
    isDone: isDone ?? this.isDone,
  );
}
