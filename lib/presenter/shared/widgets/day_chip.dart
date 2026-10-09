import 'package:flutter/material.dart';

import '../colors.dart';
import '../themes.dart';

class DayChip extends StatelessWidget {
  const DayChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.confirmBackground : AppColors.chipOff,
        shape: CircleBorder(
          side: BorderSide(
            color: selected ? AppColors.confirm : AppColors.line,
            width: selected ? 1.5 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: Text(
                label,
                style: AppText.sans(
                  12.5,
                  weight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: selected ? AppColors.deepGreen : AppColors.inkSoft,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
