import 'package:get_it/get_it.dart';

import '../../features/data/datasources/todo_local_data_sources.dart';
import '../../features/data/usecases/todo_repository_imp.dart';
import '../../features/domain/repositories/todo_repository.dart';
import '../../features/domain/usecases/add_todo.dart';
import '../../features/domain/usecases/delete_todo.dart';
import '../../features/domain/usecases/get_todos.dart';
import '../../features/domain/usecases/update_todo.dart';


final sl = GetIt.instance;

Future<void> initTodoFeature() async {
  // DATA SOURCES
  sl.registerLazySingleton<TodoLocalDataSource>(
        () => TodoLocalDataSourceImpl(),
  );

  // REPOSITORY IMPLEMENTATION
  sl.registerLazySingleton<TodoRepository>(
        () => TodoRepositoryImpl(sl()),
  );

  // USECASES
  sl.registerLazySingleton(() => GetTodos(sl()));
  sl.registerLazySingleton(() => AddTodo(sl()));
  sl.registerLazySingleton(() => UpdateTodo(sl()));
  sl.registerLazySingleton(() => DeleteTodo(sl()));
}
