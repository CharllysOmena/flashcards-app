import 'package:flashcards/presenter/language/widgets/active_language_switcher.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/confirm_dialog.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flashcards/presenter/shared/widgets/word_filter_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/training_bloc.dart';
import '../widgets/training_list_item.dart';

class TrainingPage extends StatelessWidget {
  const TrainingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Treino'),
        actions: const [ActiveLanguageSwitcher()],
      ),
      body: BlocBuilder<TrainingBloc, TrainingState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final hasWords = state.wordCount > 0;
          final bloc = context.read<TrainingBloc>();
          return ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            children: [
              PanelCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Treino manual',
                      style: AppText.serif(22, lineHeight: 26),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasWords
                          ? state.wordCount == 1
                                ? 'Pratique com a sua palavra agora.'
                                : 'Pratique com todas as ${state.wordCount} palavras agora.'
                          : 'Cadastre pelo menos uma palavra para treinar.',
                      style: AppText.sans(
                        13,
                        lineHeight: 18,
                        color: AppColors.inkSoft,
                      ),
                    ),
                    const SizedBox(height: 14),
                    PrimaryButton(
                      label: 'Começar treino',
                      onPressed: hasWords
                          ? () async {
                              final filter = await showWordFilterSheet(
                                context,
                                counts: state.filterCounts,
                              );
                              if (filter != null && context.mounted) {
                                await context.push(
                                  AppRoutes.sessionFor(filter: filter),
                                );
                              }
                            }
                          : null,
                    ),
                    if (!hasWords) ...[
                      const SizedBox(height: 12),
                      SecondaryButton(
                        label: 'Cadastrar palavra',
                        icon: Icons.add_rounded,
                        onPressed: () => context.go(AppRoutes.wordNew),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 44,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Treinos', style: AppText.serif(20)),
                    if (state.trainings.isNotEmpty)
                      _NewTrainingPill(
                        onPressed: () => context.go(AppRoutes.trainingNew),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              if (state.trainings.isEmpty)
                _TrainingsEmpty(
                  available: hasWords,
                  onCreate: () => context.go(AppRoutes.trainingNew),
                ),
              for (final training in state.trainings)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TrainingListItem(
                    training: training,
                    doneToday: state.doneTodayIds.contains(training.id),
                    scheduledToday: training.weekdays.contains(
                      state.todayWeekday,
                    ),
                    onTap: () => context.go(AppRoutes.trainingLog(training.id)),
                    onEdit: () =>
                        context.go(AppRoutes.trainingEdit(training.id)),
                    onDelete: () async {
                      final confirmed = await showConfirmDialog(
                        context,
                        title: 'Excluir treino?',
                        message:
                            'O treino das ${formatTime(training.hour, training.minute)} deixa de avisar você e o histórico dele é apagado.',
                      );
                      if (confirmed) {
                        bloc.add(TrainingEvent.trainingDeleted(training.id));
                      }
                    },
                  ),
                ),
              const SizedBox(height: 6),
              PanelCard(
                onTap: () => context.push(AppRoutes.history),
                minHeight: 72,
                padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
                child: Row(
                  children: [
                    const IconBlock(icon: Icons.calendar_today_outlined),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Histórico',
                            style: AppText.sans(15, weight: FontWeight.w600),
                          ),
                          Text(
                            !state.hasHistory
                                ? 'Nenhum treino ainda'
                                : state.streak == 0
                                ? 'Sem sequência no momento'
                                : '${formatDayCount(state.streak)} de sequência',
                            style: AppText.sans(13, color: AppColors.inkSoft),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NewTrainingPill extends StatelessWidget {
  const _NewTrainingPill({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.add_rounded, size: 20),
      label: const Text('Novo treino'),
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.chipOff,
        foregroundColor: AppColors.ink,
        minimumSize: const Size(0, 40),
        padding: const EdgeInsets.fromLTRB(10, 0, 14, 0),
        side: const BorderSide(color: AppColors.line),
        textStyle: AppText.sans(13, weight: FontWeight.w600),
        shape: const StadiumBorder(),
      ),
    );
  }
}

class _TrainingsEmpty extends StatelessWidget {
  const _TrainingsEmpty({required this.available, required this.onCreate});

  final bool available;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line, width: 1.5),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        children: [
          IconBlock(
            icon: Icons.notifications_none_rounded,
            backgroundColor: available
                ? AppColors.confirmBackground
                : AppColors.chipOff,
            foregroundColor: available
                ? AppColors.deepGreen
                : AppColors.inkSoft,
          ),
          const SizedBox(height: 12),
          Text(
            available ? 'Sem treinos agendados' : 'Treinos indisponíveis',
            textAlign: TextAlign.center,
            style: AppText.serif(20),
          ),
          const SizedBox(height: 6),
          Text(
            available
                ? 'Um treino agendado avisa você no dia e no horário que escolher, com as palavras que você definir, e guarda o histórico.'
                : 'Depois de cadastrar palavras, você poderá agendar treinos.',
            textAlign: TextAlign.center,
            style: AppText.sans(14, lineHeight: 21, color: AppColors.inkSoft),
          ),
          if (available) ...[
            const SizedBox(height: 18),
            SecondaryButton(label: 'Criar treino', onPressed: onCreate),
          ],
        ],
      ),
    );
  }
}
