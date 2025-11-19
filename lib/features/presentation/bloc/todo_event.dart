part of 'todo_bloc.dart';

abstract class TodoEvent {}

class LoadTodos extends TodoEvent {}

class AddNewTodo extends TodoEvent {
  final TodoEntity todo;
  AddNewTodo(this.todo);
}

class UpdateExistingTodo extends TodoEvent {
  final TodoEntity todo;
  UpdateExistingTodo(this.todo);
}

class DeleteExistingTodo extends TodoEvent {
  final int id;
  DeleteExistingTodo(this.id);
}
