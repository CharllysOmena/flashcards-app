import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('sessionFor', () {
    test('keeps the plain session for every word', () {
      expect(AppRoutes.sessionFor(), '/session');
    });

    test('adds the filter and reads it back', () {
      final location = AppRoutes.sessionFor(filter: WordFilter.unseen);
      expect(location, '/session?filter=unseen');
      expect(AppRoutes.filterOf(Uri.parse(location)), WordFilter.unseen);
    });

    test('combines training and filter', () {
      final uri = Uri.parse(
        AppRoutes.sessionFor(trainingId: '7', filter: WordFilter.forgotten),
      );
      expect(uri.queryParameters, {'trainingId': '7', 'filter': 'forgotten'});
    });

    test('unknown or missing filters fall back to all', () {
      expect(AppRoutes.filterOf(Uri.parse('/session')), WordFilter.all);
      expect(
        AppRoutes.filterOf(Uri.parse('/session?filter=x')),
        WordFilter.all,
      );
    });
  });

  group('initialLocationForPayload', () {
    test('opens the word list without a payload', () {
      expect(initialLocationForPayload(null), '/words');
      expect(initialLocationForPayload(''), '/words');
    });

    test('opens the training session for a training payload', () {
      expect(initialLocationForPayload('42'), '/session?trainingId=42');
    });

    test('encodes the training id', () {
      final location = initialLocationForPayload('a b&c');
      expect(Uri.parse(location).queryParameters['trainingId'], 'a b&c');
    });
  });

  group('onboardingRedirect', () {
    test('sends any route to onboarding keeping the destination', () {
      final target = onboardingRedirect(
        seen: false,
        uri: Uri.parse('/session?trainingId=42'),
      );
      final uri = Uri.parse(target!);
      expect(uri.path, '/onboarding');
      expect(uri.queryParameters['from'], '/session?trainingId=42');
    });

    test('stays on onboarding while it was not seen', () {
      expect(
        onboardingRedirect(seen: false, uri: Uri.parse('/onboarding')),
        isNull,
      );
    });

    test('does not redirect once seen', () {
      expect(onboardingRedirect(seen: true, uri: Uri.parse('/words')), isNull);
    });

    test('leaves onboarding for the original destination once seen', () {
      expect(
        onboardingRedirect(
          seen: true,
          uri: Uri.parse('/onboarding?from=%2Fsession%3FtrainingId%3D42'),
        ),
        '/session?trainingId=42',
      );
      expect(
        onboardingRedirect(seen: true, uri: Uri.parse('/onboarding')),
        '/words',
      );
    });
  });
}
