import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/todo_entity.dart';
import '../bloc/todo_bloc.dart';

class AddEditTodoPage extends StatefulWidget {
  final TodoEntity? todo;

  const AddEditTodoPage({super.key, this.todo});

  @override
  State<AddEditTodoPage> createState() => _AddEditTodoPageState();
}

class _AddEditTodoPageState extends State<AddEditTodoPage> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.todo != null) {
      titleController.text = widget.todo!.title;
      descController.text = widget.todo!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.todo != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Todo" : "Add Todo"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: Text(isEditing ? "Update" : "Add"),
              onPressed: () {
                final todo = TodoEntity(
                  id: widget.todo?.id,
                  title: titleController.text,
                  description: descController.text,
                  isCompleted: widget.todo?.isCompleted ?? false,
                );

                if (isEditing) {
                  context.read<TodoBloc>().add(UpdateExistingTodo(todo));
                } else {
                  context.read<TodoBloc>().add(AddNewTodo(todo));
                }

                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
