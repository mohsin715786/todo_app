import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/feature/todos/domain/entities/todo_entity.dart';
import 'package:todo_app/feature/todos/presentation/state/todo_provider.dart';

class TodoListPage extends ConsumerWidget{
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todoState = ref.watch(todoNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
      ),
      body: todoState.when(
        error: (error, stackTrace) => Center(child: Text('Error: $error'),),
        loading: () => const Center(child: CircularProgressIndicator(),),
        data: (todos) {
          if (todos.isEmpty){
            return const Center(child: Text('No tasks yet. Add one!'),);
          }
          return ListView.builder(
            itemCount: todos.length,
              itemBuilder: (context, index){
              final todo = todos[index];

              return ListTile(
                title: Text(todo.title,style: TextStyle(decoration: todo.isCompleted ? TextDecoration.lineThrough : null,),),
                leading: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (value) {
                      ref.read(todoNotifierProvider.notifier).toggleTodo(todo);
                    },
                ),
                trailing: IconButton(
                    onPressed: (){
                      ref.read(todoNotifierProvider.notifier).deleteTodo(todo.id);
                    },
                    icon: const Icon(Icons.delete, color: Colors.red,)),
              );
              }
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
          onPressed: (){
          final TextEditingController titleController = TextEditingController();

          showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text('New Task'),
                  content: TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      hintText: 'What needs to be done?',
                    ),
                    autofocus: true,
                  ),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                        onPressed: () {
                          if(titleController.text.trim().isNotEmpty) {
                            final newTodo = TodoEntity(
                                id: DateTime.now().microsecondsSinceEpoch.toString(),
                                title: titleController.text.trim(),
                            );

                            ref.read(todoNotifierProvider.notifier).addTodo(newTodo);

                            Navigator.of(context).pop();
                          }
                        },
                        child: const Text('Add'),
                    ),
                  ],
                );
              }
            );
          },
      ),
    );
  }
}