import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_list/features/todo/data/todo_status.dart';
import 'package:todo_list/features/todo/presentation/bloc/todo_event.dart';
import 'features/todo/data/todo_model.dart';
import 'features/todo/presentation/bloc/todo_bloc.dart';
import 'features/todo/data/todo_storage.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  Hive.registerAdapter(TodoStatusAdapter());
  await Hive.openBox<TodoModel>('todos');

  runApp(
    BlocProvider(
      create: (_) => TodoBloc(TodoStorage())..add(LoadTodos()),
      child: const MyApp(),
    ),
  );
}
