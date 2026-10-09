import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flutter/material.dart';

class TrainingCardFace extends StatelessWidget {
  const TrainingCardFace({
    super.key,
    required this.word,
    required this.isBack,
    this.lift = 0,
    this.tintColor,
    this.tintOpacity = 0,
  });

  final Word word;
  final bool isBack;
  final double lift;
  final Color? tintColor;
  final double tintOpacity;

  static const _hintOnBack = Color(0xFFB8C8BF);

  @override
  Widget build(BuildContext context) {
    final tint = tintColor;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.trainingCard),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06 + 0.08 * lift),
            blurRadius: 10 + 14 * lift,
            offset: Offset(0, 2 + 8 * lift),
          ),
        ],
      ),
      child: Container(
        clipBehavior: Clip.antiAlias,
        foregroundDecoration: tint == null || tintOpacity <= 0
            ? null
            : BoxDecoration(
                color: tint.withValues(alpha: tintOpacity),
                borderRadius: BorderRadius.circular(AppRadius.trainingCard),
              ),
        decoration: BoxDecoration(
          color: isBack ? AppColors.deepGreen : AppColors.panel,
          border: isBack ? null : Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(AppRadius.trainingCard),
        ),
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 26),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (isBack)
              Text(
                word.term,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.serif(
                  18,
                  color: AppColors.lightTextSoft,
                  weight: FontWeight.w400,
                ),
              )
            else
              Text(
                'PALAVRA',
                style: AppText.sans(
                  12,
                  weight: FontWeight.w600,
                  color: AppColors.inkSoft,
                  tracking: 0.1,
                ),
              ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                isBack ? word.translation : word.term,
                textAlign: TextAlign.center,
                style: isBack
                    ? AppText.serif(
                        52,
                        lineHeight: 58,
                        tracking: -0.03,
                        color: AppColors.lightText,
                      )
                    : AppText.serif(58, lineHeight: 62, tracking: -0.03),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.swap_horiz_rounded,
                  size: 18,
                  color: isBack ? _hintOnBack : AppColors.inkSoft,
                ),
                const SizedBox(width: 8),
                Text(
                  isBack ? 'Toque para desvirar' : 'Toque para virar',
                  style: AppText.sans(
                    13,
                    weight: FontWeight.w500,
                    color: isBack ? _hintOnBack : AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
