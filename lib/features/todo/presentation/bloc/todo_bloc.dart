import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/todo_storage.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoStorage storage;

  TodoBloc(this.storage) : super(const TodoState(todos: [])) {
    on<LoadTodos>((event, emit) {
      emit(state.copyWith(todos: storage.load()));
    });

    on<AddTodo>((event, emit) async {
      await storage.add(event.todo);
      emit(state.copyWith(todos: storage.load()));
    });

    on<UpdateTodo>((event, emit) async {
      await storage.update(event.todo);
      emit(state.copyWith(todos: storage.load()));
    });
  }
}
