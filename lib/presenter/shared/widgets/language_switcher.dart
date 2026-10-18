import 'package:flashcards/domain/entities/language.dart';
import 'package:flutter/material.dart';

import '../colors.dart';
import '../formatters.dart';
import '../themes.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Language selected;
  final ValueChanged<Language> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Idioma ${languageLabel(selected)}. Alterar',
      excludeSemantics: true,
      child: OutlinedButton(
        onPressed: () async {
          final picked = await showModalBottomSheet<Language>(
            context: context,
            backgroundColor: AppColors.panel,
            barrierColor: AppColors.scrim,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (_) => _LanguageSheet(selected: selected),
          );
          if (picked != null && picked != selected) {
            onChanged(picked);
          }
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.chipOff,
          foregroundColor: AppColors.ink,
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.fromLTRB(14, 0, 8, 0),
          side: const BorderSide(color: AppColors.line),
          textStyle: AppText.sans(13, weight: FontWeight.w600),
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(languageLabel(selected)),
            const SizedBox(width: 2),
            const Icon(Icons.expand_more_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet({required this.selected});

  final Language selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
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
            Text('Idioma', style: AppText.serif(22)),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final language in Language.values)
                    ListTile(
                      key: ValueKey('language-${language.name}'),
                      onTap: () => Navigator.of(context).pop(language),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.card),
                      ),
                      title: Text(
                        languageLabel(language),
                        style: AppText.sans(
                          16,
                          weight: language == selected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                      trailing: language == selected
                          ? const Icon(
                              Icons.check_rounded,
                              color: AppColors.confirm,
                            )
                          : null,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
