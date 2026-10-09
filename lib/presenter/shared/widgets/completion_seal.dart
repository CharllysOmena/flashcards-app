import 'package:flutter/material.dart';

import '../colors.dart';

class CompletionSeal extends StatelessWidget {
  const CompletionSeal({super.key, this.size = 120});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.confirmBackground,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.confirm, width: 3),
      ),
      child: Icon(
        Icons.check_rounded,
        size: size / 2,
        color: AppColors.confirm,
      ),
    );
  }
}
