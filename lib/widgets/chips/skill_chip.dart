import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class SkillChip extends StatelessWidget {
  final String skill;

  final bool selected;

  final VoidCallback onTap;

  const SkillChip({
    super.key,
    required this.skill,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(skill),

      selected: selected,

      onSelected: (_) => onTap(),

      selectedColor: AppColors.primary,

      checkmarkColor: Colors.white,

      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black,
      ),
    );
  }
}