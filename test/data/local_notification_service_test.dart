import 'package:flashcards/data/services/local_notification_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('notification ids are deterministic per training and weekday', () {
    expect(notificationIdFor('abc', 1), notificationIdFor('abc', 1));
    expect(notificationIdFor('abc', 1), isNot(notificationIdFor('abc', 2)));
    expect(notificationIdFor('abc', 1), isNot(notificationIdFor('abd', 1)));
  });

  test('notification ids are unique across weekdays and fit in 32 bits', () {
    final ids = {
      for (var weekday = 1; weekday <= 7; weekday++)
        notificationIdFor('1791444492000000', weekday),
    };
    expect(ids, hasLength(7));
    expect(ids.every((id) => id > 0 && id <= 0x7fffffff), isTrue);
  });

  test('notification body handles singular and plural', () {
    expect(
      notificationBodyFor(1, 'Inglês'),
      '1 palavra de inglês esperando por você',
    );
    expect(
      notificationBodyFor(10, 'Espanhol'),
      '10 palavras de espanhol esperando por você',
    );
  });
}
