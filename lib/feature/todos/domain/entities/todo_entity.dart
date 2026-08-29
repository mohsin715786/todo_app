class TodoEntity {
  final String id;
  final String title;
  final bool isCompleted;

  TodoEntity({
  required this.id,
  required this.title,
  this.isCompleted=false,
});
  TodoEntity copyWith({
    String? id,
    String? title,
    bool? isCompleted,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}