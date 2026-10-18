import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:get_it/get_it.dart';

import 'bloc/language_bloc.dart';

abstract final class LanguageDependencies {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => LanguageBloc(getIt<LanguageRepository>()));
  }
}
