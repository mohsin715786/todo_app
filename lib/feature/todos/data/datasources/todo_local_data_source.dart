import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/feature/todos/data/models/todo_model.dart';

class TodoLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String cacheKey = 'CACHED_TODOS';

  TodoLocalDataSource({required this.sharedPreferences});

  Future<List<TodoModel>> getTodos() async{
    final jsonString = sharedPreferences.getString(cacheKey);

    if(jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);

      return jsonList.map((json) => TodoModel.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<void> saveTodos(List<TodoModel> todos) async {
    final List<Map<String, dynamic>> jsonList =
        todos.map((todos) => todos.toJson()).toList();

    await sharedPreferences.setString(cacheKey, json.encode(jsonList));
  }
}