
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/entities/todo_entity.dart';

import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/update_todo.dart';
import '../../domain/usecases/delete_todo.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final UpdateTodo updateTodo;
  final DeleteTodo deleteTodo;

  TodoBloc({
    required this.getTodos,
    required this.addTodo,
    required this.updateTodo,
    required this.deleteTodo,
  }) : super(TodoInitial()) {
    on<LoadTodos>(_loadTodos);
    on<AddNewTodo>(_addTodo);
    on<UpdateExistingTodo>(_updateTodo);
    on<DeleteExistingTodo>(_deleteTodo);
  }

  Future<void> _loadTodos(
      LoadTodos event,
      Emitter<TodoState> emit,
      ) async {
    emit(TodoLoading());
    try {
      final todos = await getTodos();
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> _addTodo(
      AddNewTodo event,
      Emitter<TodoState> emit,
      ) async {
    await addTodo(event.todo);
    add(LoadTodos());
  }

  Future<void> _updateTodo(
      UpdateExistingTodo event,
      Emitter<TodoState> emit,
      ) async {
    await updateTodo(event.todo);
    add(LoadTodos());
  }

  Future<void> _deleteTodo(
      DeleteExistingTodo event,
      Emitter<TodoState> emit,
      ) async {
    await deleteTodo(event.id);
    add(LoadTodos());
  }
}
