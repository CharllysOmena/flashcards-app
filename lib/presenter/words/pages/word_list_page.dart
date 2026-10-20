import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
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

import '../bloc/word_list_bloc.dart';
import '../widgets/word_list_item.dart';

class WordListPage extends StatelessWidget {
  const WordListPage({super.key});

  static const searchThreshold = 5;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WordListBloc, WordListState>(
      builder: (context, state) {
        final hasWords = state.maybeWhen(
          ready: (_, _, allWords, _, _) => allWords.isNotEmpty,
          orElse: () => false,
        );
        return Scaffold(
          appBar: AppBar(
            title: const Text('Palavras'),
            actions: const [ActiveLanguageSwitcher()],
          ),
          floatingActionButton: hasWords
              ? FloatingActionButton.extended(
                  onPressed: () => context.go(AppRoutes.wordNew),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Nova palavra'),
                )
              : null,
          body: state.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            ready: (storedWords, language, allWords, visibleWords, query) =>
                allWords.isEmpty
                ? _EmptyWords(language: storedWords.isEmpty ? null : language)
                : _WordList(
                    allWords: allWords,
                    words: visibleWords,
                    query: query,
                  ),
          ),
        );
      },
    );
  }
}

class _WordList extends StatelessWidget {
  const _WordList({
    required this.allWords,
    required this.words,
    required this.query,
  });

  final List<Word> allWords;
  final List<Word> words;
  final String query;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<WordListBloc>();
    final total = allWords.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 96),
      children: [
        PanelCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatWordCount(total),
                      style: AppText.serif(28, lineHeight: 32, tracking: -0.02),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Uma sessão leva 1–2 minutos',
                      style: AppText.sans(13, color: AppColors.inkSoft),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              PrimaryButton(
                label: 'Treinar agora',
                height: 44,
                expanded: false,
                onPressed: () async {
                  final filter = await showWordFilterSheet(
                    context,
                    counts: countWordsByFilter(allWords),
                  );
                  if (filter != null && context.mounted) {
                    await context.push(AppRoutes.sessionFor(filter: filter));
                  }
                },
              ),
            ],
          ),
        ),
        if (total > WordListPage.searchThreshold)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: _SearchField(
              onChanged: (value) {
                bloc.add(WordListEvent.searchChanged(value));
              },
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 20, 4, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Suas palavras', style: AppText.label()),
                Text('$total', style: AppText.label()),
              ],
            ),
          ),
        const SizedBox(height: 12),
        if (words.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: Text(
              'Nenhuma palavra encontrada para “${query.trim()}”.',
              textAlign: TextAlign.center,
              style: AppText.sans(15, lineHeight: 22, color: AppColors.inkSoft),
            ),
          ),
        for (final word in words)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: WordListItem(
              word: word,
              onTap: () => context.go(AppRoutes.wordEdit(word.id)),
              confirmDelete: () => showConfirmDialog(
                context,
                title: 'Excluir “${word.term}”?',
                message: 'A palavra e a tradução saem da lista. Isso não pode ser desfeito.',
              ),
              onDeleted: () => bloc.add(WordListEvent.deleted(word.id)),
            ),
          ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.card),
      borderSide: const BorderSide(color: AppColors.line),
    );
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      cursorColor: AppColors.ink,
      style: AppText.sans(15),
      decoration: InputDecoration(
        hintText: 'Buscar palavra ou tradução',
        hintStyle: AppText.sans(15, color: AppColors.inkSoft),
        prefixIcon: const Icon(
          Icons.search_rounded,
          size: 20,
          color: AppColors.inkSoft,
        ),
        filled: true,
        fillColor: AppColors.panel,
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        enabledBorder: border,
        border: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppColors.deepGreen, width: 2),
        ),
      ),
    );
  }
}

class _EmptyWords extends StatelessWidget {
  const _EmptyWords({required this.language});

  final Language? language;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          children: [
            SizedBox(
              width: 150,
              height: 140,
              child: Stack(
                children: [
                  Positioned(
                    left: 30,
                    top: 6,
                    child: Transform.rotate(
                      angle: 0.14,
                      child: Container(
                        width: 96,
                        height: 120,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.line, width: 1.5),
                          borderRadius: BorderRadius.circular(AppRadius.chip),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    top: 14,
                    child: Transform.rotate(
                      angle: -0.105,
                      child: Container(
                        width: 96,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.panel,
                          border: Border.all(color: AppColors.line),
                          borderRadius: BorderRadius.circular(AppRadius.chip),
                        ),
                        child: const Icon(
                          Icons.add_rounded,
                          size: 32,
                          color: AppColors.confirm,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text(
              language == null
                  ? 'Nenhuma palavra ainda'
                  : 'Nenhuma palavra em ${languageLabel(language!).toLowerCase()}',
              textAlign: TextAlign.center,
              style: AppText.serif(28, lineHeight: 34, tracking: -0.02),
            ),
            const SizedBox(height: 10),
            Text(
              'Cadastre a primeira palavra e depois vire os cards para treinar.',
              textAlign: TextAlign.center,
              style: AppText.sans(15, lineHeight: 22, color: AppColors.inkSoft),
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: language == null
                  ? 'Cadastrar primeira palavra'
                  : 'Cadastrar palavra',
              onPressed: () => context.go(AppRoutes.wordNew),
            ),
          ],
        ),
      ),
    );
  }
}
