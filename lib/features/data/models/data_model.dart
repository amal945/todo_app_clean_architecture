import '../../domain/entities/todo_entity.dart';

class TodoModel {
  final int? id;
  final String title;
  final String description;
  final int isCompleted; // SQLite uses int (0/1), not bool

  TodoModel({
    this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  // Convert domain entity → model (for DB)
  factory TodoModel.fromEntity(TodoEntity entity) {
    return TodoModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      isCompleted: entity.isCompleted ? 1 : 0,
    );
  }

  // Convert DB row → model
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      isCompleted: map['isCompleted'],
    );
  }

  // Convert model → domain entity
  TodoEntity toEntity() {
    return TodoEntity(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted == 1,
    );
  }

  // Convert model → Map for SQLite insertion
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
    };
  }
}
