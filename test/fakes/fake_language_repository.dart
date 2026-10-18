import 'dart:async';

import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';

class FakeLanguageRepository implements LanguageRepository {
  FakeLanguageRepository([this.active = Language.english]);

  Language active;
  final StreamController<Language> _changes = StreamController.broadcast();

  @override
  Stream<Language> watchActive() => Stream.multi((controller) {
    controller.add(active);
    final subscription = _changes.stream.listen(controller.add);
    controller.onCancel = subscription.cancel;
  });

  @override
  Future<Language> getActive() async => active;

  @override
  Future<void> setActive(Language language) async {
    active = language;
    _changes.add(language);
  }
}
