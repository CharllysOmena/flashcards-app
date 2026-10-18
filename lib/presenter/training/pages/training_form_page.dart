import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/app_select_field.dart';
import 'package:flashcards/presenter/shared/widgets/app_text_field.dart';
import 'package:flashcards/presenter/shared/widgets/day_chip.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/training_form_bloc.dart';
import '../widgets/time_picker_sheet.dart';

class TrainingFormPage extends StatelessWidget {
  const TrainingFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TrainingFormBloc, TrainingFormState>(
      listenWhen: (previous, current) =>
          current.status == TrainingFormStatus.saved,
      listener: (context, state) => context.pop(),
      builder: (context, state) {
        final bloc = context.read<TrainingFormBloc>();
        return Scaffold(
          appBar: AppBar(
            title: Text(
              state.original == null ? 'Novo treino' : 'Editar treino',
            ),
          ),
          body: state.status == TrainingFormStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                          children: [
                            const FieldLabel('Horário'),
                            _TimeField(
                              hour: state.hour,
                              minute: state.minute,
                              onTap: () async {
                                final picked = await showTimePickerSheet(
                                  context,
                                  hour: state.hour,
                                  minute: state.minute,
                                );
                                if (picked != null) {
                                  bloc.add(
                                    TrainingFormEvent.timeChanged(
                                      hour: picked.hour,
                                      minute: picked.minute,
                                    ),
                                  );
                                }
                              },
                            ),
                            const SizedBox(height: 22),
                            const FieldLabel('Dias da semana'),
                            _WeekdayChips(
                              selected: state.weekdays,
                              invalid: state.weekdaysInvalid,
                              onToggle: (weekday) => bloc.add(
                                TrainingFormEvent.weekdayToggled(weekday),
                              ),
                            ),
                            if (state.weekdaysInvalid)
                              const FieldError('Selecione ao menos um dia.'),
                            Wrap(
                              children: [
                                GhostButton(
                                  label: 'Todos os dias',
                                  underlined: true,
                                  fontSize: 13,
                                  onPressed: () => bloc.add(
                                    const TrainingFormEvent.allDaysSelected(),
                                  ),
                                ),
                                GhostButton(
                                  label: 'Dias úteis',
                                  underlined: true,
                                  fontSize: 13,
                                  onPressed: () => bloc.add(
                                    const TrainingFormEvent.weekdaysSelected(),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            AppSelectField<Language>(
                              label: 'Idioma',
                              hint: 'Selecione',
                              options: [
                                for (final language in Language.values)
                                  (
                                    value: language,
                                    label: languageLabel(language),
                                  ),
                              ],
                              selectedIndex: state.language.index,
                              onChanged: (language) => bloc.add(
                                TrainingFormEvent.languageChanged(language),
                              ),
                            ),
                            const SizedBox(height: 22),
                            AppSelectField<WordClass?>(
                              label: 'Palavras',
                              hint: 'Selecione',
                              options: [
                                (
                                  value: null,
                                  label: 'Geral (todas as classes)',
                                ),
                                for (final wordClass in WordClass.values)
                                  (
                                    value: wordClass,
                                    label: wordClassLabel(wordClass),
                                  ),
                              ],
                              selectedIndex: state.wordClass == null
                                  ? 0
                                  : state.wordClass!.index + 1,
                              onChanged: (wordClass) => bloc.add(
                                TrainingFormEvent.wordClassChanged(wordClass),
                              ),
                            ),
                            const SizedBox(height: 22),
                            const FieldLabel('Palavras por treino'),
                            _WordCountStepper(
                              count: state.wordCount,
                              onDecrement:
                                  state.wordCount >
                                      TrainingFormBloc.minWordCount
                                  ? () => bloc.add(
                                      const TrainingFormEvent.countDecremented(),
                                    )
                                  : null,
                              onIncrement: () => bloc.add(
                                const TrainingFormEvent.countIncremented(),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.wordCount == TrainingFormBloc.minWordCount
                                  ? 'Mínimo de 1 palavra por treino.'
                                  : _availabilityText(
                                      state.language,
                                      state.wordClass,
                                      state.totalWords,
                                    ),
                              style: AppText.sans(13, color: AppColors.inkSoft),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                        child: PrimaryButton(
                          label: 'Salvar',
                          onPressed: () =>
                              bloc.add(const TrainingFormEvent.submitted()),
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

String _availabilityText(
  Language language,
  WordClass? wordClass,
  int totalWords,
) {
  final inLanguage = ' em ${languageLabel(language).toLowerCase()}';
  final suffix = wordClass == null
      ? inLanguage
      : ' da classe ${wordClassLabel(wordClass).toLowerCase()}$inLanguage';
  return switch (totalWords) {
    0 => 'Você ainda não tem palavras$suffix.',
    1 => 'Você tem 1 palavra cadastrada$suffix.',
    _ => 'Você tem $totalWords palavras cadastradas$suffix.',
  };
}

class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.hour,
    required this.minute,
    required this.onTap,
  });

  final int hour;
  final int minute;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Horário ${formatTime(hour, minute)}. Alterar',
      excludeSemantics: true,
      child: Material(
        color: AppColors.panel,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: const BorderSide(color: AppColors.line, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 88,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 20),
              child: Row(
                children: [
                  const IconBlock(icon: Icons.access_time_rounded),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      formatTime(hour, minute),
                      style: AppText.serif(44, lineHeight: 48, tracking: -0.03),
                    ),
                  ),
                  Text('Alterar', style: AppText.label()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WeekdayChips extends StatelessWidget {
  const _WeekdayChips({
    required this.selected,
    required this.invalid,
    required this.onToggle,
  });

  final List<int> selected;
  final bool invalid;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: invalid
          ? const EdgeInsets.symmetric(horizontal: 4, vertical: 8)
          : EdgeInsets.zero,
      decoration: invalid
          ? BoxDecoration(
              color: AppColors.alertBackground,
              border: Border.all(color: AppColors.alert, width: 1.5),
              borderRadius: BorderRadius.circular(18),
            )
          : null,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: 342,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var weekday = 1; weekday <= 7; weekday++)
                DayChip(
                  key: ValueKey('weekday-$weekday'),
                  label: weekdayLabels[weekday - 1],
                  selected: selected.contains(weekday),
                  onTap: () => onToggle(weekday),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 22),
      style: IconButton.styleFrom(
        fixedSize: const Size(48, 48),
        backgroundColor: AppColors.chipOff,
        foregroundColor: AppColors.ink,
        disabledBackgroundColor: const Color(0xFFF1F2EC),
        disabledForegroundColor: AppColors.muted,
        side: const BorderSide(color: AppColors.line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}

class _WordCountStepper extends StatelessWidget {
  const _WordCountStepper({
    required this.count,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int count;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: SizedBox(
        height: 76,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _StepperButton(
              icon: Icons.remove_rounded,
              tooltip: 'Diminuir',
              onPressed: onDecrement,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$count',
                  key: const ValueKey('word-count'),
                  style: AppText.serif(38, lineHeight: 40, tracking: -0.02),
                ),
                Text(
                  count == 1 ? 'palavra' : 'palavras',
                  style: AppText.sans(12, color: AppColors.inkSoft),
                ),
              ],
            ),
            _StepperButton(
              icon: Icons.add_rounded,
              tooltip: 'Aumentar',
              onPressed: onIncrement,
            ),
          ],
        ),
      ),
    );
  }
}
