import 'dart:async';

import 'package:papa_johns/app/core/events/events/pj_event.dart';
import 'package:papa_johns/app/core/logging/pj_logger.dart';

final _logger = PJLogger('PJEventBus');

class PJEventBus {
  PJEventBus() : _streamController = StreamController.broadcast();

  final StreamController _streamController;

  StreamController get streamController => _streamController;

  void publish(PJEvent event) {
    _logger.log('Event ${event.name} published.');
    streamController.add(event);
  }

  Stream<T> subscribe<T>() {
    if (T == dynamic) {
      return streamController.stream as Stream<T>;
    } else {
      return streamController.stream.where((event) => event is T).cast<T>();
    }
  }
}
