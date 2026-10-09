import 'package:flutter/widgets.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

abstract final class AppRoutes {
  static const onboarding = '/onboarding';
  static const words = '/words';
  static const wordNew = '/words/new';
  static const training = '/training';
  static const trainingNew = '/training/new';
  static const session = '/session';
  static const history = '/history';

  static const fromParameter = 'from';
  static const trainingIdParameter = 'trainingId';

  static String wordEdit(String id) => '/words/${Uri.encodeComponent(id)}/edit';

  static String trainingEdit(String id) =>
      '/training/${Uri.encodeComponent(id)}/edit';

  static String trainingLog(String id) =>
      '/training/${Uri.encodeComponent(id)}';

  static String sessionFor({String? trainingId}) => trainingId == null
      ? session
      : Uri(
          path: session,
          queryParameters: {trainingIdParameter: trainingId},
        ).toString();
}

String initialLocationForPayload(String? payload) =>
    payload == null || payload.isEmpty
    ? AppRoutes.words
    : AppRoutes.sessionFor(trainingId: payload);

String? onboardingRedirect({required bool seen, required Uri uri}) {
  final atOnboarding = uri.path == AppRoutes.onboarding;
  if (!seen && !atOnboarding) {
    return Uri(
      path: AppRoutes.onboarding,
      queryParameters: {AppRoutes.fromParameter: uri.toString()},
    ).toString();
  }
  if (seen && atOnboarding) {
    return uri.queryParameters[AppRoutes.fromParameter] ?? AppRoutes.words;
  }
  return null;
}
