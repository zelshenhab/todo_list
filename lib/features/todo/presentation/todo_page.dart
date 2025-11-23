import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/features/todo/data/todo_status.dart';
import 'package:todo_list/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_list/features/todo/presentation/bloc/todo_state.dart';
import 'package:todo_list/features/todo/presentation/widgets/create_todo_bottom_sheet.dart';
import 'package:todo_list/features/todo/presentation/widgets/todo_section.dart';
import '../../../../core/theme/app_colors.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Todo",
          style: TextStyle(
            color: AppColors.textBlack,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
        actions: [
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (sheetContext) {
                  return BlocProvider.value(
                    value: context.read<TodoBloc>(),
                    child: const CreateTodoBottomSheet(),
                  );
                },
              );
            },
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                TodoSection(
                  title: "К выполнению",
                  status: TodoStatus.toDo,
                  todos: state.todos,
                ),
                const SizedBox(height: 16),
                TodoSection(
                  title: "В работе",
                  status: TodoStatus.inProgress,
                  todos: state.todos,
                ),
                const SizedBox(height: 16),
                TodoSection(
                  title: "На проверке",
                  status: TodoStatus.review,
                  todos: state.todos,
                ),
                const SizedBox(height: 16),
                TodoSection(
                  title: "Выполнено",
                  status: TodoStatus.done,
                  todos: state.todos,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
