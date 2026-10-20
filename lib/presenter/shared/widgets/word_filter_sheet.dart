import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flutter/material.dart';

Future<WordFilter?> showWordFilterSheet(
  BuildContext context, {
  required Map<WordFilter, int> counts,
}) {
  return showModalBottomSheet<WordFilter>(
    context: context,
    backgroundColor: AppColors.panel,
    barrierColor: AppColors.scrim,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _WordFilterSheet(counts: counts),
  );
}

class _WordFilterSheet extends StatelessWidget {
  const _WordFilterSheet({required this.counts});

  final Map<WordFilter, int> counts;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text('O que você quer treinar?', style: AppText.serif(22)),
            const SizedBox(height: 8),
            for (final filter in WordFilter.values)
              _FilterOption(
                filter: filter,
                count: counts[filter] ?? 0,
                onTap: () => Navigator.of(context).pop(filter),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilterOption extends StatelessWidget {
  const _FilterOption({
    required this.filter,
    required this.count,
    required this.onTap,
  });

  final WordFilter filter;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = count > 0;
    return ListTile(
      key: ValueKey('word-filter-${filter.name}'),
      enabled: enabled,
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      title: Text(
        wordFilterLabel(filter),
        style: AppText.sans(
          16,
          weight: FontWeight.w600,
          color: enabled ? AppColors.ink : AppColors.placeholder,
        ),
      ),
      subtitle: Text(
        _description(filter),
        style: AppText.sans(13, color: AppColors.inkSoft),
      ),
      trailing: Text(
        '$count',
        style: AppText.sans(
          15,
          weight: FontWeight.w700,
          color: enabled ? AppColors.deepGreen : AppColors.placeholder,
        ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
      ),
    );
  }
}

String _description(WordFilter filter) => switch (filter) {
  WordFilter.all => 'Todas as palavras do idioma',
  WordFilter.recommended => 'As que você mais erra e as que não vê há tempo',
  WordFilter.forgotten => 'As que você não lembrou da última vez',
  WordFilter.unseen => 'As que ainda não foram treinadas',
};
