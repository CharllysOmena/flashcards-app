import 'dart:math';

import '../entities/word.dart';

const recommendedSessionSize = 10;

const _errorRateWeight = 0.5;
const _recentWeight = 0.35;
const _stalenessWeight = 0.15;
const _staleAfterDays = 14;
const _recentResultWeights = [1.0, 0.8, 0.6, 0.4, 0.2];
const _priorWeight = 2;

double recommendationScore(Word word, DateTime now) {
  final errorRate =
      (word.timesForgotten + _priorWeight / 2) /
      (word.timesSeen + _priorWeight);
  final lastTrainedAt = word.lastTrainedAt;
  final days = lastTrainedAt == null ? 0 : now.difference(lastTrainedAt).inDays;
  final staleness = (days / _staleAfterDays).clamp(0.0, 1.0);
  return _errorRateWeight * errorRate +
      _recentWeight * recentErrorWeight(word.recentResults) +
      _stalenessWeight * staleness;
}

double recentErrorWeight(List<WordResult> results) {
  var total = 0.0;
  var weights = 0.0;
  for (var i = 0; i < min(results.length, _recentResultWeights.length); i++) {
    weights += _recentResultWeights[i];
    if (results[i] == WordResult.forgotten) {
      total += _recentResultWeights[i];
    }
  }
  return (total + 0.5) / (weights + 1);
}

List<Word> recommendWords(
  List<Word> words,
  DateTime now,
  Random random, {
  int limit = recommendedSessionSize,
}) {
  final shuffled = [...words]..shuffle(random);
  final scored =
      [
        for (var i = 0; i < shuffled.length; i++)
          (
            word: shuffled[i],
            score: recommendationScore(shuffled[i], now),
            order: i,
          ),
      ]..sort((a, b) {
        final byScore = b.score.compareTo(a.score);
        return byScore != 0 ? byScore : a.order.compareTo(b.order);
      });
  return [for (final item in scored.take(limit)) item.word]..shuffle(random);
}
