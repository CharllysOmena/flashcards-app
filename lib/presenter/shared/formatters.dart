import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';

const weekdayLabels = ['seg', 'ter', 'qua', 'qui', 'sex', 'sáb', 'dom'];

String formatTime(int hour, int minute) =>
    '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

String formatWeekdays(List<int> weekdays) {
  if (weekdays.length == 7) {
    return 'todos os dias';
  }
  final sorted = [...weekdays]..sort();
  return sorted.map((day) => weekdayLabels[day - 1]).join(' ');
}

String formatWordCount(int count) =>
    count == 1 ? '1 palavra' : '$count palavras';

String formatDayCount(int count) => count == 1 ? '1 dia' : '$count dias';

String wordFilterLabel(WordFilter filter) => switch (filter) {
  WordFilter.all => 'Todas',
  WordFilter.recommended => 'Recomendadas',
  WordFilter.forgotten => 'Erradas',
  WordFilter.unseen => 'Novas',
};

String wordClassLabel(WordClass? wordClass) => switch (wordClass) {
  WordClass.noun => 'Substantivo',
  WordClass.verb => 'Verbo',
  WordClass.adjective => 'Adjetivo',
  WordClass.adverb => 'Advérbio',
  WordClass.pronoun => 'Pronome',
  WordClass.preposition => 'Preposição',
  WordClass.conjunction => 'Conjunção',
  WordClass.interjection => 'Interjeição',
  WordClass.expression => 'Expressão',
  null => 'Geral',
};

String languageLabel(Language language) => switch (language) {
  Language.english => 'Inglês',
  Language.spanish => 'Espanhol',
  Language.french => 'Francês',
  Language.german => 'Alemão',
  Language.italian => 'Italiano',
  Language.portuguese => 'Português',
  Language.japanese => 'Japonês',
  Language.korean => 'Coreano',
  Language.mandarin => 'Mandarim',
  Language.russian => 'Russo',
};
