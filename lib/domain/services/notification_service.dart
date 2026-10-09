import '../entities/training.dart';

typedef NotificationSelectCallback = void Function(String payload);

abstract class NotificationService {
  abstract NotificationSelectCallback? onSelect;

  Future<void> init();

  Future<bool> requestPermission();

  Future<void> scheduleTraining(Training training, {required int wordCount});

  Future<void> cancelTraining(String trainingId);

  Future<String?> getLaunchPayload();
}
