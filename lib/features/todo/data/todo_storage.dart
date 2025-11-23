import 'package:hive/hive.dart';
import 'todo_model.dart';

class TodoStorage {
  final Box<TodoModel> box = Hive.box<TodoModel>('todos');

  List<TodoModel> load() => box.values.toList();

  Future<void> add(TodoModel todo) => box.put(todo.id, todo);

  Future<void> update(TodoModel todo) => box.put(todo.id, todo);

  Future<void> delete(String id) => box.delete(id);
}
