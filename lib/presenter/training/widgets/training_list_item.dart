import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';

class TrainingListItem extends StatelessWidget {
  const TrainingListItem({
    super.key,
    required this.training,
    required this.doneToday,
    required this.scheduledToday,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final Training training;
  final bool doneToday;
  final bool scheduledToday;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      onTap: onTap,
      accentColor: doneToday || !scheduledToday
          ? AppColors.confirm
          : AppColors.alert,
      minHeight: 76,
      padding: const EdgeInsets.fromLTRB(19, 10, 4, 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      formatTime(training.hour, training.minute),
                      style: AppText.serif(28, lineHeight: 30, tracking: -0.02),
                    ),
                    if (doneToday || scheduledToday) ...[
                      const SizedBox(width: 10),
                      _TodayBadge(done: doneToday),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatWeekdays(training.weekdays)} · ${formatWordCount(training.wordCount)} · ${wordClassLabel(training.wordClass)}',
                  style: AppText.sans(13, color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            tooltip: 'Editar treino',
            icon: const Icon(Icons.edit_outlined, size: 22),
            color: AppColors.inkSoft,
          ),
          IconButton(
            onPressed: onDelete,
            tooltip: 'Excluir treino',
            icon: const Icon(Icons.delete_outline_rounded, size: 22),
            color: AppColors.alert,
          ),
        ],
      ),
    );
  }
}

class _TodayBadge extends StatelessWidget {
  const _TodayBadge({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: done ? AppColors.confirmBackground : AppColors.alertBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        done ? 'Feito hoje' : 'Pendente hoje',
        style: AppText.sans(
          11,
          weight: FontWeight.w600,
          color: done ? AppColors.confirmText : AppColors.alert,
        ),
      ),
    );
  }
}
