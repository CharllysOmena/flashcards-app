import 'dart:async';

class InMemoryStore<T> {
  InMemoryStore([List<T> initial = const []]) : items = [...initial];

  List<T> items;
  final StreamController<List<T>> _changes = StreamController.broadcast();

  void replace(List<T> next) {
    items = next;
    _changes.add(List.unmodifiable(items));
  }

  Stream<List<T>> watch() => Stream.multi((controller) {
    controller.add(List.unmodifiable(items));
    final subscription = _changes.stream.listen(controller.add);
    controller.onCancel = subscription.cancel;
  });
}
