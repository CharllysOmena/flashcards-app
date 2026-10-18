import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/app_select_field.dart';
import 'package:flashcards/presenter/shared/widgets/app_text_field.dart';
import 'package:flashcards/presenter/shared/widgets/confirm_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/word_form_bloc.dart';

class WordFormPage extends StatelessWidget {
  const WordFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WordFormBloc, WordFormState>(
      listenWhen: (previous, current) =>
          current.status == WordFormStatus.saved ||
          current.status == WordFormStatus.deleted,
      listener: (context, state) => context.pop(),
      builder: (context, state) {
        final bloc = context.read<WordFormBloc>();
        final original = state.original;
        return Scaffold(
          appBar: AppBar(
            title: Text(original == null ? 'Nova palavra' : 'Editar palavra'),
          ),
          body: state.status == WordFormStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                          children: [
                            AppTextField(
                              label: 'Palavra',
                              hint: 'ex.: lighthouse',
                              initialValue: state.term,
                              autofocus: original == null,
                              errorText: state.termInvalid
                                  ? 'Informe a palavra.'
                                  : null,
                              onChanged: (value) =>
                                  bloc.add(WordFormEvent.termChanged(value)),
                            ),
                            const SizedBox(height: 22),
                            AppTextField(
                              label: 'Tradução',
                              hint: 'ex.: farol',
                              initialValue: state.translation,
                              textInputAction: TextInputAction.done,
                              errorText: state.translationInvalid
                                  ? 'Informe a tradução.'
                                  : null,
                              onChanged: (value) => bloc.add(
                                WordFormEvent.translationChanged(value),
                              ),
                              onSubmitted: () =>
                                  bloc.add(const WordFormEvent.submitted()),
                            ),
                            const SizedBox(height: 22),
                            AppSelectField<WordClass?>(
                              label: 'Classe (opcional)',
                              hint: 'Selecione',
                              options: [
                                (value: null, label: 'Não sei'),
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
                                WordFormEvent.wordClassChanged(wordClass),
                              ),
                            ),
                            const SizedBox(height: 22),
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
                                WordFormEvent.languageChanged(language),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                        child: Column(
                          children: [
                            PrimaryButton(
                              label: 'Salvar',
                              onPressed: () =>
                                  bloc.add(const WordFormEvent.submitted()),
                            ),
                            if (original != null) ...[
                              const SizedBox(height: 4),
                              SizedBox(
                                height: 56,
                                width: double.infinity,
                                child: GhostButton(
                                  label: 'Excluir palavra',
                                  color: AppColors.alert,
                                  fontSize: 16,
                                  onPressed: () async {
                                    final confirmed = await showConfirmDialog(
                                      context,
                                      title: 'Excluir “${original.term}”?',
                                      message: 'A palavra e a tradução saem da lista. Isso não pode ser desfeito.',
                                    );
                                    if (confirmed) {
                                      bloc.add(const WordFormEvent.deleted());
                                    }
                                  },
                                ),
                              ),
                            ],
                          ],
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
