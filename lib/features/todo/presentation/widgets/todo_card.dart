import 'package:flutter/material.dart';
import '../../data/todo_model.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/todo_status.dart';
import 'todo_status_badge.dart';

class TodoCard extends StatelessWidget {
  final TodoModel todo;

  const TodoCard({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final isOverdue =
        todo.dueDate.isBefore(DateTime.now()) && todo.status != TodoStatus.done;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.bookmark,
                color: AppColors.red, 
                size: 22,
              ),
              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  todo.title,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textBlack,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 14,
                color: AppColors.textGrey,
              ),
              const SizedBox(width: 6),

              Text(
                "${todo.dueDate.day}.${todo.dueDate.month}.${todo.dueDate.year}",
                style: const TextStyle(fontSize: 14, color: AppColors.textGrey),
              ),

              const Spacer(),

              if (isOverdue) const TodoStatusBadge(),
            ],
          ),
        ],
      ),
    );
  }
}
