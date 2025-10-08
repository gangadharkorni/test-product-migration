import 'package:logging/logging.dart';

final class PJLogger {
  PJLogger(String loggerName) {
    _logger = Logger(loggerName);
  }

  late final Logger _logger;

  void log(String message) {
    _logger.info(message);
  }
}
