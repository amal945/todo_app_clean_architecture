import '../entities/todo_entity.dart';

abstract class TodoRepository {
  Future<List<TodoEntity>> getTodos();
  Future<int> addTodo(TodoEntity todo);
  Future<int> updateTodo(TodoEntity todo);
  Future<int> deleteTodo(int id);
}


/// Define what are the actions done and what kind of data is being passed through