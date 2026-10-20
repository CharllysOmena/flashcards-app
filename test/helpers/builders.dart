import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/entities/training_day.dart';
import 'package:flashcards/domain/entities/training_record.dart';
import 'package:flashcards/domain/entities/word.dart';

final fixedNow = DateTime(2026, 10, 8, 9, 30);

DateTime fixedClock() => fixedNow;

Word buildWord(
  String id, {
  String? term,
  String? translation,
  WordClass? wordClass = WordClass.noun,
  WordResult? lastResult,
  Language language = Language.english,
  int timesSeen = 0,
  int timesForgotten = 0,
  List<WordResult> recentResults = const [],
  DateTime? lastTrainedAt,
}) => Word(
  id: id,
  term: term ?? 'term-$id',
  translation: translation ?? 'translation-$id',
  createdAt: DateTime(2026, 10, 1),
  language: language,
  wordClass: wordClass,
  lastResult: lastResult,
  timesSeen: timesSeen,
  timesForgotten: timesForgotten,
  recentResults: recentResults,
  lastTrainedAt: lastTrainedAt,
);

Training buildTraining(
  String id, {
  int hour = 8,
  int minute = 0,
  List<int> weekdays = const [1, 3, 5],
  int wordCount = 10,
  WordClass? wordClass,
  DateTime? createdAt,
  Language language = Language.english,
}) => Training(
  id: id,
  hour: hour,
  minute: minute,
  weekdays: weekdays,
  wordCount: wordCount,
  language: language,
  wordClass: wordClass,
  createdAt: createdAt ?? DateTime(2026, 10, 1),
);

TrainingDay buildDay(int year, int month, int day, {int trained = 5}) =>
    TrainingDay(
      date: DateTime(year, month, day),
      trainedCount: trained,
      rememberedCount: trained,
    );

TrainingRecord buildRecord(
  String trainingId,
  int year,
  int month,
  int day, {
  int total = 5,
  int remembered = 4,
}) => TrainingRecord(
  trainingId: trainingId,
  date: DateTime(year, month, day),
  total: total,
  remembered: remembered,
);
