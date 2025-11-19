import '../../domain/entities/todo_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_data_sources.dart';
import '../models/data_model.dart';


class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource localDataSource;

  TodoRepositoryImpl(this.localDataSource);

  @override
  Future<List<TodoEntity>> getTodos() async {
    final models = await localDataSource.getTodos();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<int> addTodo(TodoEntity todo) async {
    final model = TodoModel.fromEntity(todo);
    return await localDataSource.addTodo(model);
  }

  @override
  Future<int> updateTodo(TodoEntity todo) async {
    final model = TodoModel.fromEntity(todo);
    return await localDataSource.updateTodo(model);
  }

  @override
  Future<int> deleteTodo(int id) async {
    return await localDataSource.deleteTodo(id);
  }
}
