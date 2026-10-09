import 'package:flashcards/domain/entities/training_log_entry.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../bloc/training_log_bloc.dart';

class TrainingLogPage extends StatelessWidget {
  const TrainingLogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico do treino')),
      body: BlocConsumer<TrainingLogBloc, TrainingLogState>(
        listenWhen: (previous, current) =>
            current.maybeWhen(missing: () => true, orElse: () => false),
        listener: (context, state) => context.pop(),
        builder: (context, state) => state.maybeWhen(
          ready: (training, entries, doneCount, missedCount) => SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                    children: [
                      Text(
                        formatTime(training.hour, training.minute),
                        style: AppText.serif(
                          44,
                          lineHeight: 48,
                          tracking: -0.03,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${formatWeekdays(training.weekdays)} · ${formatWordCount(training.wordCount)} · ${wordClassLabel(training.wordClass)}',
                        style: AppText.sans(14, color: AppColors.inkSoft),
                      ),
                      const SizedBox(height: 16),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: StatPanel(
                                value: doneCount,
                                label: doneCount == 1
                                    ? 'treino feito'
                                    : 'treinos feitos',
                                positive: doneCount > 0,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: StatPanel(
                                value: missedCount,
                                label: missedCount == 1
                                    ? 'treino perdido'
                                    : 'treinos perdidos',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      if (entries.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Text(
                            'O primeiro dia agendado aparece aqui.',
                            textAlign: TextAlign.center,
                            style: AppText.sans(
                              14,
                              lineHeight: 21,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ),
                      for (final entry in entries)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _LogEntryItem(entry: entry),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: PrimaryButton(
                    label: 'Treinar agora',
                    onPressed: () => context.push(
                      AppRoutes.sessionFor(trainingId: training.id),
                    ),
                  ),
                ),
              ],
            ),
          ),
          orElse: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}

class _LogEntryItem extends StatelessWidget {
  const _LogEntryItem({required this.entry});

  final TrainingLogEntry entry;

  static final _dateFormat = DateFormat("EEE, d 'de' MMM", 'pt_BR');

  @override
  Widget build(BuildContext context) {
    final record = entry.record;
    final (label, color) = switch (entry.status) {
      TrainingLogStatus.done => (
        record == null
            ? 'Feito'
            : 'Feito · ${record.remembered}/${record.total}',
        AppColors.confirm,
      ),
      TrainingLogStatus.missed => ('Perdido', AppColors.alert),
      TrainingLogStatus.pending => ('Pendente', AppColors.inkSoft),
    };
    return PanelCard(
      accentColor: entry.status == TrainingLogStatus.pending
          ? AppColors.line
          : color,
      minHeight: 56,
      padding: const EdgeInsets.fromLTRB(19, 10, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _dateFormat.format(entry.date),
              style: AppText.sans(15, weight: FontWeight.w500),
            ),
          ),
          Text(
            label,
            style: AppText.sans(13, weight: FontWeight.w600, color: color),
          ),
        ],
      ),
    );
  }
}
