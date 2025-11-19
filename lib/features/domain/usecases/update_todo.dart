import '../repositories/todo_repository.dart';
import '../entities/todo_entity.dart';

class UpdateTodo {
  final TodoRepository repository;

  UpdateTodo(this.repository);

  Future<int> call(TodoEntity todo) async {
    return await repository.updateTodo(todo);
  }
}
