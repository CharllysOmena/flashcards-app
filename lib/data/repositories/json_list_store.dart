import 'dart:async';
import 'dart:convert';

import 'package:flashcards/domain/services/preferences_service.dart';

class JsonListStore<T> {
  JsonListStore({
    required this.preferences,
    required this.key,
    required this.fromJson,
    required this.toJson,
  });

  final PreferencesService preferences;
  final String key;
  final T Function(Map<String, dynamic> json) fromJson;
  final Map<String, dynamic> Function(T item) toJson;
  final StreamController<List<T>> _changes = StreamController.broadcast();

  Future<List<T>> read() async {
    final raw = await preferences.getString(key);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();
    } on Object {
      return [];
    }
  }

  Future<void> write(List<T> items) async {
    await preferences.setString(key, jsonEncode(items.map(toJson).toList()));
    _changes.add(List.unmodifiable(items));
  }

  Stream<List<T>> watch() {
    late final StreamController<List<T>> controller;
    StreamSubscription<List<T>>? subscription;
    controller = StreamController<List<T>>(
      onListen: () async {
        subscription = _changes.stream.listen(controller.add);
        final current = await read();
        if (!controller.isClosed) {
          controller.add(current);
        }
      },
      onCancel: () => subscription?.cancel(),
    );
    return controller.stream;
  }
}
