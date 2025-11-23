import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TodoSectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final bool expanded;

  const TodoSectionHeader({
    super.key,
    required this.title,
    required this.count,
    required this.expanded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),

          const Spacer(),

          Text(
            "$count",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),

          const SizedBox(width: 10),

          Icon(
            expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: AppColors.textBlack,
            size: 26,
          ),
        ],
      ),
    );
  }
}
