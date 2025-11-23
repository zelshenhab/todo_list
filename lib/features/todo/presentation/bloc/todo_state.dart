import 'package:equatable/equatable.dart';
import '../../data/todo_model.dart';

class TodoState extends Equatable {
  final List<TodoModel> todos;

  const TodoState({required this.todos});

  TodoState copyWith({List<TodoModel>? todos}) =>
      TodoState(todos: todos ?? this.todos);

  @override
  List<Object?> get props => [todos];
}
