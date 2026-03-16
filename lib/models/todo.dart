class Todo {
  String title;
  DateTime createdAt;
  int priority;
  bool isCompleted;

  Todo({
    required this.title,
    required this.createdAt,
    required this.priority,
    this.isCompleted = false,
  });
}