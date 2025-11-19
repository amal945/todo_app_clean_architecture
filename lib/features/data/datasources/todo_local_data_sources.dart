import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/data_model.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();
  Future<int> addTodo(TodoModel todo);
  Future<int> updateTodo(TodoModel todo);
  Future<int> deleteTodo(int id);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  static Database? _db;

  // Open DB (singleton)
  Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'todos.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE todos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            isCompleted INTEGER
          )
        ''');
      },
    );
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    final db = await database;
    final results = await db.query('todos');

    return results.map((e) => TodoModel.fromMap(e)).toList();
  }

  @override
  Future<int> addTodo(TodoModel todo) async {
    final db = await database;
    return await db.insert('todos', todo.toMap());
  }

  @override
  Future<int> updateTodo(TodoModel todo) async {
    final db = await database;
    return await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  @override
  Future<int> deleteTodo(int id) async {
    final db = await database;
    return await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
