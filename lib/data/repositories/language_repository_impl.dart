import 'dart:async';

import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/services/preferences_service.dart';

class LanguageRepositoryImpl implements LanguageRepository {
  LanguageRepositoryImpl(this._preferences);

  static const storageKey = 'active_language';
  static const fallback = Language.english;

  final PreferencesService _preferences;
  final StreamController<Language> _changes = StreamController.broadcast();

  @override
  Stream<Language> watchActive() {
    late final StreamController<Language> controller;
    StreamSubscription<Language>? subscription;
    controller = StreamController<Language>(
      onListen: () async {
        subscription = _changes.stream.listen(controller.add);
        final current = await getActive();
        if (!controller.isClosed) {
          controller.add(current);
        }
      },
      onCancel: () => subscription?.cancel(),
    );
    return controller.stream;
  }

  @override
  Future<Language> getActive() async {
    final name = await _preferences.getString(storageKey);
    return Language.values
            .where((language) => language.name == name)
            .firstOrNull ??
        fallback;
  }

  @override
  Future<void> setActive(Language language) async {
    await _preferences.setString(storageKey, language.name);
    _changes.add(language);
  }
}
