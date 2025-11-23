import 'package:hive/hive.dart';

part 'todo_status.g.dart';

@HiveType(typeId: 2)
enum TodoStatus {
  @HiveField(0)
  toDo,

  @HiveField(1)
  inProgress,

  @HiveField(2)
  review,

  @HiveField(3)
  done,
}
