import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/todo_model.dart';
import '../../data/todo_status.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import 'package:uuid/uuid.dart';

class CreateTodoBottomSheet extends StatefulWidget {
  const CreateTodoBottomSheet({super.key});

  @override
  State<CreateTodoBottomSheet> createState() => _CreateTodoBottomSheetState();
}

class _CreateTodoBottomSheetState extends State<CreateTodoBottomSheet> {
  final titleController = TextEditingController();
  final dateController = TextEditingController();

  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    final valid = titleController.text.isNotEmpty && selectedDate != null;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Создание задачи",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 20),

          AppTextField(
            controller: titleController,
            hint: "Задача",
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 16),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (selectedDate != null)
                const Padding(
                  padding: EdgeInsets.only(bottom: 6),
                  child: Text(
                    "Дата завершения",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

              TextField(
                controller: dateController,
                readOnly: true,
                onTap: pickDate,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textBlack,
                ),
                decoration: InputDecoration(
                  hintText: "Выберите",
                  hintStyle: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 16,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColors.textGrey,
                    size: 20,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.border,
                      width: 1.2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.6,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFADB3BC),
                    minimumSize: const Size(double.infinity, 48),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Отменить",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: ElevatedButton(
                  onPressed: valid
                      ? () {
                          final todo = TodoModel(
                            id: const Uuid().v4(),
                            title: titleController.text,
                            dueDate: selectedDate!,
                            status: TodoStatus.toDo,
                          );

                          context.read<TodoBloc>().add(AddTodo(todo));
                          Navigator.pop(context);
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: valid
                        ? AppColors.primary
                        : AppColors.primary.withOpacity(0.4),
                    disabledBackgroundColor: AppColors.primary.withOpacity(0.4),
                    minimumSize: const Size(double.infinity, 48),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Применить",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> pickDate() async {
    final now = DateTime.now();

    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
        dateController.text =
            "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
      });
    }
  }
}
