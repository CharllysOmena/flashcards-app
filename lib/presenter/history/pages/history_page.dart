import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../bloc/history_bloc.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  static const _locale = 'pt_BR';

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HistoryBloc>();
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico')),
      body: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) => state.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          ready: (days, month, today, trainedDaysInMonth, streak, canGoNext) {
            final monthName = DateFormat.MMMM(_locale).format(month);
            final isEmpty = days.isEmpty;
            return SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                      children: [
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: StatPanel(
                                  value: trainedDaysInMonth.length,
                                  label: trainedDaysInMonth.length == 1
                                      ? 'dia treinado em $monthName'
                                      : 'dias treinados em $monthName',
                                  positive: trainedDaysInMonth.isNotEmpty,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: StatPanel(
                                  value: streak,
                                  label: streak == 1
                                      ? 'dia de sequência atual'
                                      : 'dias de sequência atual',
                                  positive: streak > 0,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () =>
                                  bloc.add(const HistoryEvent.previousMonth()),
                              tooltip: 'Mês anterior',
                              icon: const Icon(Icons.chevron_left_rounded),
                              color: AppColors.ink,
                            ),
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '$monthName de ${month.year}',
                                  style: AppText.serif(20),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: canGoNext
                                  ? () =>
                                        bloc.add(const HistoryEvent.nextMonth())
                                  : null,
                              tooltip: 'Próximo mês',
                              icon: const Icon(Icons.chevron_right_rounded),
                              color: AppColors.ink,
                              disabledColor: AppColors.muted,
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        PanelCard(
                          padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
                          child: _MonthGrid(
                            month: month,
                            today: today,
                            trainedDays: trainedDaysInMonth,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Wrap(
                          spacing: 18,
                          runSpacing: 8,
                          children: [
                            _Legend(
                              label: 'Dia treinado',
                              color: AppColors.confirm,
                            ),
                            _Legend(
                              label: 'Sem treino',
                              color: AppColors.chipOff,
                              borderColor: AppColors.line,
                            ),
                            _Legend(
                              label: 'Hoje',
                              color: Colors.transparent,
                              borderColor: AppColors.deepGreen,
                              borderWidth: 2,
                            ),
                          ],
                        ),
                        if (isEmpty) ...[
                          const SizedBox(height: 26),
                          Text(
                            'Seu primeiro treino aparece aqui',
                            textAlign: TextAlign.center,
                            style: AppText.serif(22),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Cada dia em que você treinar fica marcado no calendário.',
                            textAlign: TextAlign.center,
                            style: AppText.sans(
                              14,
                              lineHeight: 21,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (isEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                      child: PrimaryButton(
                        label: 'Treinar agora',
                        onPressed: () => context.push(AppRoutes.session),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({
    required this.label,
    required this.color,
    this.borderColor,
    this.borderWidth = 1,
  });

  final String label;
  final Color color;
  final Color? borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: borderColor == null
                ? null
                : Border.all(color: borderColor!, width: borderWidth),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppText.sans(12, color: AppColors.inkSoft)),
      ],
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.month,
    required this.today,
    required this.trainedDays,
  });

  final DateTime month;
  final DateTime today;
  final List<int> trainedDays;

  static const _weekdayInitials = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final leading = DateTime(month.year, month.month).weekday % 7;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final cells = <Widget>[
      for (final initial in _weekdayInitials)
        SizedBox(
          height: 28,
          child: Center(
            child: Text(
              initial,
              style: AppText.sans(
                12,
                weight: FontWeight.w600,
                color: AppColors.inkSoft,
              ),
            ),
          ),
        ),
      for (var i = 0; i < leading; i++) const SizedBox(height: 44),
      for (var day = 1; day <= daysInMonth; day++)
        _DayCell(
          day: day,
          trained: trainedDays.contains(day),
          isToday: DateTime(month.year, month.month, day) == today,
          isFuture: DateTime(month.year, month.month, day).isAfter(today),
        ),
    ];
    return Column(
      children: [
        for (var row = 0; row * 7 < cells.length; row++)
          Padding(
            padding: EdgeInsets.only(top: row == 0 ? 0 : 4),
            child: Row(
              children: [
                for (var column = 0; column < 7; column++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: row * 7 + column < cells.length
                          ? cells[row * 7 + column]
                          : const SizedBox(height: 44),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.trained,
    required this.isToday,
    required this.isFuture,
  });

  final int day;
  final bool trained;
  final bool isToday;
  final bool isFuture;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: '$day${trained ? ', dia treinado' : ''}${isToday ? ', hoje' : ''}',
      excludeSemantics: true,
      child: Container(
        key: ValueKey('day-$day'),
        height: 44,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isToday ? AppColors.deepGreen : Colors.transparent,
            width: 2,
          ),
        ),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: trained
                ? AppColors.confirm
                : isFuture
                ? Colors.transparent
                : AppColors.chipOff,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$day',
            style: AppText.sans(
              14,
              weight: trained
                  ? FontWeight.w600
                  : isFuture
                  ? FontWeight.w400
                  : FontWeight.w500,
              color: trained
                  ? AppColors.lightText
                  : isFuture
                  ? AppColors.placeholder
                  : AppColors.ink,
            ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
      ),
    );
  }
}
