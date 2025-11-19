class TodoEntity {
  final int? id;          // id will be auto-incremented by SQLite
  final String title;
  final String description;
  final bool isCompleted;

  TodoEntity({
    this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  // A copy method helps during updates
  TodoEntity copyWith({
    int? id,
    String? title,
    String? description,
    bool? isCompleted,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
