import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/services/notification_service.dart';

class FakeNotificationService implements NotificationService {
  bool initialized = false;
  bool permissionGranted = true;
  int permissionRequests = 0;
  String? launchPayload;
  final List<({Training training, int wordCount, String languageLabel})>
  scheduled = [];
  final List<String> cancelled = [];
  final List<String> calls = [];

  @override
  NotificationSelectCallback? onSelect;

  @override
  Future<void> init() async => initialized = true;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    calls.add('permission');
    return permissionGranted;
  }

  @override
  Future<void> scheduleTraining(
    Training training, {
    required int wordCount,
    required String languageLabel,
  }) async {
    scheduled.add((
      training: training,
      wordCount: wordCount,
      languageLabel: languageLabel,
    ));
    calls.add('schedule:${training.id}');
  }

  @override
  Future<void> cancelTraining(String trainingId) async {
    cancelled.add(trainingId);
    calls.add('cancel:$trainingId');
  }

  @override
  Future<String?> getLaunchPayload() async => launchPayload;
}
