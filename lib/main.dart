import 'dart:async';

import 'package:flashcards/app_module.dart';
import 'package:flashcards/app_widget.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await initializeDateFormatting('pt_BR');
  setupDependencies(GetIt.I);

  final notifications = GetIt.I<NotificationService>();
  await notifications.init();
  final router = AppRouter.create(
    initialLocation: initialLocationForPayload(
      await notifications.getLaunchPayload(),
    ),
  );
  notifications.onSelect = (payload) {
    unawaited(router.push(AppRoutes.sessionFor(trainingId: payload)));
  };

  runApp(AppWidget(router: router));
}
