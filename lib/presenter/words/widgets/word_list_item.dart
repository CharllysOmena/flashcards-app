import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';

class WordListItem extends StatelessWidget {
  const WordListItem({
    super.key,
    required this.word,
    required this.onTap,
    required this.confirmDelete,
    required this.onDeleted,
  });

  final Word word;
  final VoidCallback onTap;
  final Future<bool> Function() confirmDelete;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    final result = word.lastResult;
    final wordClass = word.wordClass;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: Dismissible(
        key: ValueKey('word-${word.id}'),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) => confirmDelete(),
        onDismissed: (_) => onDeleted(),
        background: Container(
          color: AppColors.alertBackground,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.delete_outline_rounded,
                size: 22,
                color: AppColors.alert,
              ),
              const SizedBox(height: 4),
              Text(
                'Excluir',
                style: AppText.sans(
                  12,
                  weight: FontWeight.w700,
                  color: AppColors.alert,
                ),
              ),
            ],
          ),
        ),
        child: PanelCard(
          onTap: onTap,
          minHeight: 68,
          accentColor: switch (result) {
            WordResult.remembered => AppColors.confirm,
            WordResult.forgotten => AppColors.alert,
            null => AppColors.line,
          },
          padding: const EdgeInsets.fromLTRB(19, 10, 4, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(word.term, style: AppText.serif(20, lineHeight: 24)),
                    const SizedBox(height: 1),
                    Text(
                      wordClass == null
                          ? word.translation
                          : '${word.translation} · ${wordClassLabel(wordClass).toLowerCase()}',
                      style: AppText.sans(14, color: AppColors.inkSoft),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 52,
                height: 44,
                child: Center(
                  child: switch (result) {
                    WordResult.remembered => const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: AppColors.confirm,
                      semanticLabel: 'Lembrada na última sessão',
                    ),
                    WordResult.forgotten => const Icon(
                      Icons.close_rounded,
                      size: 20,
                      color: AppColors.alert,
                      semanticLabel: 'Não lembrada na última sessão',
                    ),
                    null => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.chipOff,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'nova',
                        style: AppText.sans(
                          11,
                          weight: FontWeight.w600,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
