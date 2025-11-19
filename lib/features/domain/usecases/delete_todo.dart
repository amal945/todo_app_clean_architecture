import '../repositories/todo_repository.dart';

class DeleteTodo {
  final TodoRepository repository;

  DeleteTodo(this.repository);

  Future<int> call(int id) async {
    return await repository.deleteTodo(id);
  }
}
