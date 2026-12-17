// MODEL: immutable class (final fields, const constructor).
// To "change" a task we create a copy with copyWith.
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.description,
    this.isDone = false,
  });

  final int id;
  final String title;
  final String description;
  final bool isDone;

  Task copyWith({bool? isDone}) => Task(
    id: id,
    title: title,
    description: description,
    isDone: isDone ?? this.isDone,
  );
}
