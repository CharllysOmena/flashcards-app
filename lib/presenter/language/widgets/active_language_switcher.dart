import 'package:flashcards/presenter/shared/widgets/language_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/language_bloc.dart';

class ActiveLanguageSwitcher extends StatelessWidget {
  const ActiveLanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(
        child: BlocBuilder<LanguageBloc, LanguageState>(
          builder: (context, state) => LanguageSwitcher(
            selected: state.language,
            onChanged: (language) => context.read<LanguageBloc>().add(
              LanguageEvent.changed(language),
            ),
          ),
        ),
      ),
    );
  }
}
