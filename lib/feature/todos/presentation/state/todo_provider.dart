import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/feature/todos/data/datasources/todo_local_data_source.dart';
import 'package:todo_app/feature/todos/data/repositories/todo_repository_impl.dart';
import 'package:todo_app/feature/todos/domain/entities/todo_entity.dart';
import 'package:todo_app/feature/todos/domain/repositories/todo_repository.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref){
  throw UnimplementedError();
});

final todoLocalDataSourceProvider = Provider<TodoLocalDataSource>((ref){
  final prefs = ref.watch(sharedPreferencesProvider);
  return TodoLocalDataSource(sharedPreferences: prefs);
});

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  final dataSource = ref.watch(todoLocalDataSourceProvider);
  return TodoRepositoryImpl(localDataSource: dataSource);
});


class TodoNotifier extends AsyncNotifier<List<TodoEntity>> {

  @override
  Future<List<TodoEntity>> build() async{
    final repository = ref.read(todoRepositoryProvider);
    return await repository.getTodos();
  }

  Future<void> addTodo(TodoEntity todo) async{
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async{
      final repository = ref.read(todoRepositoryProvider);
      await repository.addTodo(todo);
      return await repository.getTodos();
    });
  }

  Future<void> toggleTodo(TodoEntity todo) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(todoRepositoryProvider);

      final updatedTodo = todo.copyWith(isCompleted: !todo.isCompleted);
      await repository.updateTodo(updatedTodo);

      return await repository.getTodos();
    });
  }

  Future<void> deleteTodo(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(todoRepositoryProvider);
      await repository.deleteTodo(id);
      return await repository.getTodos();
    });
  }
}

final todoNotifierProvider = AsyncNotifierProvider<TodoNotifier, List<TodoEntity>>((){
  return TodoNotifier();
});
