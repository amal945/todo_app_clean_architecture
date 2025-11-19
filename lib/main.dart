import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/dependecy_injection/todo_injection.dart';
import 'features/presentation/bloc/todo_bloc.dart';
import 'features/presentation/pages/todo_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initTodoFeature(); // important
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoBloc(
        getTodos: sl(),
        addTodo: sl(),
        updateTodo: sl(),
        deleteTodo: sl(),
      )..add(LoadTodos()),
      child: MaterialApp(home: const TodoListPage()),
    );
  }
}
