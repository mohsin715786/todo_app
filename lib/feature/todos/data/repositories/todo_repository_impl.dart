import 'package:todo_app/feature/todos/data/datasources/todo_local_data_source.dart';
import 'package:todo_app/feature/todos/data/models/todo_model.dart';
import 'package:todo_app/feature/todos/domain/entities/todo_entity.dart';
import 'package:todo_app/feature/todos/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl extends TodoRepository{
  final TodoLocalDataSource localDataSource;

  TodoRepositoryImpl({required this.localDataSource});

  @override
  Future<List<TodoEntity>> getTodos() async {
    return await localDataSource.getTodos();
  }

  @override
  Future<void> addTodo(TodoEntity todo) async {
    final todos = await localDataSource.getTodos();

    final newTodo = TodoModel(
        id: todo.id,
        title: todo.title,
        isCompleted: todo.isCompleted,
    );

    todos.add(newTodo);
    await localDataSource.saveTodos(todos);
  }

  @override
  Future<void> updateTodo(TodoEntity todo) async {
    final todos = await localDataSource.getTodos();

    final index = todos.indexWhere((t) => t.id == todo.id);

    if(index != -1) {
      todos[index] = TodoModel(
          id: todo.id,
          title: todo.title,
          isCompleted: todo.isCompleted,
      );
      await localDataSource.saveTodos(todos);
    }
  }

  @override
  Future<void> deleteTodo(String id) async {
    final todos = await localDataSource.getTodos();

    todos.removeWhere((t) => t.id == id);
    await localDataSource.saveTodos(todos);
  }
}