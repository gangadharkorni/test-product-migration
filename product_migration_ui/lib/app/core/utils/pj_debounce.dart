import 'dart:async';

class _PJDebounceOperation {
  _PJDebounceOperation(this.callback, this.timer);

  void Function() callback;
  Timer timer;
}

class PJDebounce {
  final Map<String, _PJDebounceOperation> _operations = {};

  void run(String tag, Duration duration, void Function() onExecute) {
    if (duration == Duration.zero) {
      _operations[tag]?.timer.cancel();
      _operations.remove(tag);
      onExecute();
    } else {
      _operations[tag]?.timer.cancel();

      _operations[tag] = _PJDebounceOperation(
        onExecute,
        Timer(duration, () {
          _operations[tag]?.timer.cancel();
          _operations.remove(tag);
          onExecute();
        }),
      );
    }
  }

  void cancel(String tag) {
    _operations[tag]?.timer.cancel();
    _operations.remove(tag);
  }

  void cancelAll() {
    for (final operation in _operations.values) {
      operation.timer.cancel();
    }
    _operations.clear();
  }

  bool isDebouncing() => _count() > 0;

  int _count() => _operations.length;
}
