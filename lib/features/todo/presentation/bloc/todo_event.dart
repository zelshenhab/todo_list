import 'package:equatable/equatable.dart';
import '../../data/todo_model.dart';

abstract class TodoEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  final TodoModel todo;
  AddTodo(this.todo);
}

class UpdateTodo extends TodoEvent {
  final TodoModel todo;
  UpdateTodo(this.todo);
}
