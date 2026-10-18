import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

int notificationIdFor(String trainingId, int weekday) {
  var hash = 0x811c9dc5;
  for (final unit in trainingId.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xffffffff;
  }
  return (hash % 200000000) * 10 + weekday;
}

String notificationBodyFor(int wordCount, String languageLabel) {
  final language = languageLabel.toLowerCase();
  return wordCount == 1
      ? '1 palavra de $language esperando por você'
      : '$wordCount palavras de $language esperando por você';
}

class LocalNotificationService implements NotificationService {
  LocalNotificationService(this._plugin);

  static const fallbackTimezone = 'America/Sao_Paulo';
  static const channelId = 'training_reminders';
  static const channelName = 'Lembretes de treino';
  static const notificationTitle = 'Hora de treinar';

  final FlutterLocalNotificationsPlugin _plugin;

  @override
  NotificationSelectCallback? onSelect;

  @override
  Future<void> init() async {
    try {
      tz_data.initializeTimeZones();
      tz.setLocalLocation(tz.getLocation(await _localTimezone()));
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@drawable/ic_notification'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestSoundPermission: false,
            requestBadgePermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: (response) {
          final payload = response.payload;
          if (payload != null && payload.isNotEmpty) {
            onSelect?.call(payload);
          }
        },
      );
    } on Object {
      return;
    }
  }

  @override
  Future<bool> requestPermission() async {
    try {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android != null) {
        return await android.requestNotificationsPermission() ?? false;
      }
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (ios != null) {
        return await ios.requestPermissions(alert: true, sound: true) ?? false;
      }
      return false;
    } on Object {
      return false;
    }
  }

  @override
  Future<void> scheduleTraining(
    Training training, {
    required int wordCount,
    required String languageLabel,
  }) async {
    for (final weekday in training.weekdays) {
      try {
        await _plugin.zonedSchedule(
          id: notificationIdFor(training.id, weekday),
          title: notificationTitle,
          body: notificationBodyFor(wordCount, languageLabel),
          scheduledDate: _nextOccurrence(
            weekday,
            training.hour,
            training.minute,
          ),
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(channelId, channelName),
            iOS: DarwinNotificationDetails(presentBadge: false),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
          payload: training.id,
        );
      } on Object {
        continue;
      }
    }
  }

  @override
  Future<void> cancelTraining(String trainingId) async {
    for (var weekday = 1; weekday <= 7; weekday++) {
      try {
        await _plugin.cancel(id: notificationIdFor(trainingId, weekday));
      } on Object {
        continue;
      }
    }
  }

  @override
  Future<String?> getLaunchPayload() async {
    try {
      final details = await _plugin.getNotificationAppLaunchDetails();
      if (details == null || !details.didNotificationLaunchApp) {
        return null;
      }
      return details.notificationResponse?.payload;
    } on Object {
      return null;
    }
  }

  Future<String> _localTimezone() async {
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.getLocation(info.identifier);
      return info.identifier;
    } on Object {
      return fallbackTimezone;
    }
  }

  tz.TZDateTime _nextOccurrence(int weekday, int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    while (scheduled.weekday != weekday || !scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
