import '../entities/language.dart';

abstract class LanguageRepository {
  Stream<Language> watchActive();
  Future<Language> getActive();
  Future<void> setActive(Language language);
}
