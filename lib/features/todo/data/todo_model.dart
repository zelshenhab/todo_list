import 'package:hive/hive.dart';
import 'todo_status.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 1)
class TodoModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  DateTime dueDate;

  @HiveField(3)
  TodoStatus status;

  TodoModel({
    required this.id,
    required this.title,
    required this.dueDate,
    required this.status,
  });
}
