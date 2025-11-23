import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TodoStatusBadge extends StatelessWidget {
  const TodoStatusBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.red,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        "Просрочена",
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
