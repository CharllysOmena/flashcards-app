import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/training_session_bloc.dart';
import '../widgets/answer_bar.dart';
import '../widgets/session_summary.dart';
import '../widgets/training_card.dart';

class TrainingSessionPage extends StatelessWidget {
  const TrainingSessionPage({super.key});

  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.words);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<TrainingSessionBloc>();
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TrainingSessionBloc, TrainingSessionState>(
          builder: (context, state) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: state.when(
              loading: () => const Center(
                key: ValueKey('loading'),
                child: CircularProgressIndicator(),
              ),
              empty: (language, wordClass, filter) => _EmptySession(
                key: const ValueKey('empty'),
                language: language,
                wordClass: wordClass,
                filter: filter,
                onClose: () => _leave(context),
                onAddWord: () => context.go(AppRoutes.wordNew),
                onTrainAll: () =>
                    bloc.add(const TrainingSessionEvent.started()),
              ),
              inProgress: (words, index, isFlipped, answers, _, _) =>
                  _SessionView(
                    key: const ValueKey('session'),
                    words: words,
                    index: index,
                    isFlipped: isFlipped,
                    lastAnswer: answers.lastOrNull,
                    onClose: () => _leave(context),
                    onFlip: () =>
                        bloc.add(const TrainingSessionEvent.flipped()),
                    onAnswer: (remembered) => bloc.add(
                      TrainingSessionEvent.answered(remembered: remembered),
                    ),
                  ),
              finished: (total, remembered, toReview, streak, lastDays, _, _) =>
                  SessionSummary(
                    key: const ValueKey('summary'),
                    total: total,
                    remembered: remembered,
                    toReview: toReview,
                    streak: streak,
                    lastDays: lastDays,
                    onDone: () => _leave(context),
                    onRestart: () =>
                        bloc.add(const TrainingSessionEvent.restarted()),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SessionView extends StatelessWidget {
  const _SessionView({
    super.key,
    required this.words,
    required this.index,
    required this.isFlipped,
    required this.lastAnswer,
    required this.onClose,
    required this.onFlip,
    required this.onAnswer,
  });

  final List<Word> words;
  final int index;
  final bool isFlipped;
  final bool? lastAnswer;
  final VoidCallback onClose;
  final VoidCallback onFlip;
  final ValueChanged<bool> onAnswer;

  @override
  Widget build(BuildContext context) {
    final total = words.length;
    return Column(
      children: [
        SizedBox(
          height: 56,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: onClose,
                  tooltip: 'Sair do treino',
                  icon: const Icon(Icons.close_rounded),
                  color: AppColors.inkSoft,
                ),
                Text(
                  '${index + 1} de $total',
                  style: AppText.sans(14, weight: FontWeight.w600).copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: (index + 1) / total),
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 4,
                backgroundColor: AppColors.line,
                color: AppColors.deepGreen,
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: TrainingCard(
              word: words[index],
              index: index,
              remaining: total - index - 1,
              isFlipped: isFlipped,
              lastAnswer: lastAnswer,
              onFlip: onFlip,
              onAnswer: onAnswer,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: AnswerBar(
            isFlipped: isFlipped,
            index: index,
            onFlip: onFlip,
            onAnswer: onAnswer,
          ),
        ),
      ],
    );
  }
}

class _EmptySession extends StatelessWidget {
  const _EmptySession({
    super.key,
    required this.language,
    required this.wordClass,
    required this.filter,
    required this.onClose,
    required this.onAddWord,
    required this.onTrainAll,
  });

  final Language? language;
  final WordClass? wordClass;
  final WordFilter filter;
  final VoidCallback onClose;
  final VoidCallback onAddWord;
  final VoidCallback onTrainAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 56,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: IconButton(
                onPressed: onClose,
                tooltip: 'Sair do treino',
                icon: const Icon(Icons.close_rounded),
                color: AppColors.inkSoft,
              ),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  Text(
                    'Nenhuma palavra para treinar',
                    textAlign: TextAlign.center,
                    style: AppText.serif(28, lineHeight: 34, tracking: -0.02),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _emptyMessage(language, wordClass, filter),
                    textAlign: TextAlign.center,
                    style: AppText.sans(
                      15,
                      lineHeight: 22,
                      color: AppColors.inkSoft,
                    ),
                  ),
                  const SizedBox(height: 28),
                  if (filter == WordFilter.all)
                    PrimaryButton(
                      label: 'Cadastrar palavra',
                      icon: Icons.add_rounded,
                      onPressed: onAddWord,
                    )
                  else
                    PrimaryButton(
                      label: 'Treinar todas',
                      onPressed: onTrainAll,
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

String _emptyMessage(
  Language? language,
  WordClass? wordClass,
  WordFilter filter,
) {
  final inLanguage = language == null
      ? ''
      : ' em ${languageLabel(language).toLowerCase()}';
  switch (filter) {
    case WordFilter.forgotten:
      return 'Nenhuma palavra errada$inLanguage. Bom sinal!';
    case WordFilter.unseen:
      return 'Todas as palavras$inLanguage já foram treinadas.';
    case WordFilter.all:
    case WordFilter.recommended:
      break;
  }
  if (wordClass != null) {
    return 'Este treino usa a classe ${wordClassLabel(wordClass).toLowerCase()}, e você ainda não tem palavras nela.';
  }
  if (language != null) {
    return 'Você ainda não tem palavras em ${languageLabel(language).toLowerCase()}.';
  }
  return 'Cadastre pelo menos uma palavra para começar um treino.';
}
