import 'package:flutter/material.dart';
import '../../data/todo_model.dart';
import '../../data/todo_status.dart';
import 'todo_section_header.dart';
import 'todo_card.dart';

class TodoSection extends StatefulWidget {
  final String title;
  final TodoStatus status;
  final List<TodoModel> todos;

  const TodoSection({
    super.key,
    required this.title,
    required this.status,
    required this.todos,
  });

  @override
  State<TodoSection> createState() => _TodoSectionState();
}

class _TodoSectionState extends State<TodoSection> {
  bool expanded = true;

  @override
  Widget build(BuildContext context) {
    final filtered = widget.todos
        .where((t) => t.status == widget.status)
        .toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => expanded = !expanded),
            child: TodoSectionHeader(
              title: widget.title,
              count: filtered.length,
              expanded: expanded,
            ),
          ),

          if (expanded)
            ...filtered.map((t) => TodoCard(todo: t)).toList(),
        ],
      ),
    );
  }
}
