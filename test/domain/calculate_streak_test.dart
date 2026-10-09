import 'package:flashcards/domain/usecases/calculate_streak.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/builders.dart';

void main() {
  final today = DateTime(2026, 10, 8, 15);

  test('is zero without history', () {
    expect(calculateStreak([], today), 0);
  });

  test('counts consecutive days ending today', () {
    final days = [
      buildDay(2026, 10, 8),
      buildDay(2026, 10, 7),
      buildDay(2026, 10, 6),
      buildDay(2026, 10, 4),
    ];
    expect(calculateStreak(days, today), 3);
  });

  test('keeps the streak alive when today has no training yet', () {
    final days = [buildDay(2026, 10, 7), buildDay(2026, 10, 6)];
    expect(calculateStreak(days, today), 2);
  });

  test('is zero when the last training was before yesterday', () {
    expect(calculateStreak([buildDay(2026, 10, 5)], today), 0);
  });

  test('crosses month boundaries', () {
    final days = [buildDay(2026, 9, 30), buildDay(2026, 10, 1)];
    expect(calculateStreak(days, DateTime(2026, 10, 1)), 2);
  });
}
