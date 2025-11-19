import '../repositories/todo_repository.dart';
import '../entities/todo_entity.dart';

class AddTodo {
  final TodoRepository repository;

  AddTodo(this.repository);

  Future<int> call(TodoEntity todo) async {
    return await repository.addTodo(todo);
  }
}
