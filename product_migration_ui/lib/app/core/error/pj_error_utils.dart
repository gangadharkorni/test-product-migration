import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

abstract class PJErrorUtils {
  static bool shouldBypassError(Object error) {
    if (error is StateError) {
      final message = error.message;
      return message.contains('Cannot emit new states after calling close') ||
          message.contains('Cannot add new events after calling close');
    }

    if (error is PlatformException) {
      return error.code.contains('paymentCanceled');
    }

    return false;
  }

  static bool shouldBypassFlutterError(FlutterErrorDetails errorDetails) {
    if (errorDetails.library?.contains('image') ?? false) {
      return true;
    }
    return false;
  }
}
