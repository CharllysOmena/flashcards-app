import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/completion_seal.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';

import '../bloc/training_session_bloc.dart';

class SessionSummary extends StatelessWidget {
  const SessionSummary({
    super.key,
    required this.total,
    required this.remembered,
    required this.toReview,
    required this.streak,
    required this.lastDays,
    required this.onDone,
    required this.onRestart,
  });

  final int total;
  final int remembered;
  final List<Word> toReview;
  final int streak;
  final List<StreakDay> lastDays;
  final VoidCallback onDone;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
            children: [
              const Center(child: CompletionSeal()),
              const SizedBox(height: 20),
              Text(
                'Treino concluído',
                textAlign: TextAlign.center,
                style: AppText.serif(34, lineHeight: 40, tracking: -0.02),
              ),
              const SizedBox(height: 6),
              Text(
                'Mais uma sessão curta no caderno.',
                textAlign: TextAlign.center,
                style: AppText.sans(15, color: AppColors.inkSoft),
              ),
              const SizedBox(height: 24),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: StatPanel(
                        value: total,
                        label: total == 1
                            ? 'palavra treinada'
                            : 'palavras treinadas',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatPanel(
                        value: remembered,
                        label: remembered == 1 ? 'lembrada' : 'lembradas',
                        positive: true,
                      ),
                    ),
                  ],
                ),
              ),
              if (toReview.isNotEmpty) ...[
                const SizedBox(height: 18),
                Text('Para rever', style: AppText.label()),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final word in toReview)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.alertBackground,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          word.term,
                          style: AppText.sans(
                            14,
                            weight: FontWeight.w600,
                            color: AppColors.alert,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 18),
              PanelCard(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Sequência', style: AppText.label()),
                        Text(
                          formatDayCount(streak),
                          style: AppText.sans(13, weight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (final day in lastDays) _StreakDot(day: day),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            children: [
              PrimaryButton(label: 'Concluir', onPressed: onDone),
              const SizedBox(height: 12),
              SecondaryButton(label: 'Treinar de novo', onPressed: onRestart),
            ],
          ),
        ),
      ],
    );
  }
}

class _StreakDot extends StatelessWidget {
  const _StreakDot({required this.day});

  final StreakDay day;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 38,
          height: 38,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: day.isToday ? AppColors.deepGreen : Colors.transparent,
              width: 2,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: day.trained ? AppColors.confirm : AppColors.chipOff,
              border: Border.all(
                color: day.trained ? AppColors.confirm : AppColors.line,
              ),
            ),
            child: day.trained
                ? const Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: AppColors.lightText,
                  )
                : null,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          day.isToday ? 'hoje' : weekdayLabels[day.date.weekday - 1],
          style: AppText.sans(
            11,
            weight: FontWeight.w600,
            color: day.isToday ? AppColors.ink : AppColors.inkSoft,
          ),
        ),
      ],
    );
  }
}
