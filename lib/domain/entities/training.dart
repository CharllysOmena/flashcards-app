import 'package:freezed_annotation/freezed_annotation.dart';

import 'word.dart';

part 'training.freezed.dart';

@freezed
abstract class Training with _$Training {
  const factory Training({
    required String id,
    required int hour,
    required int minute,
    required List<int> weekdays,
    required int wordCount,
    required DateTime createdAt,
    WordClass? wordClass,
  }) = _Training;
}
