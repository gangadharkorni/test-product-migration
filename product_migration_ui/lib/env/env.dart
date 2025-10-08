// ignore_for_file: do_not_use_environment

import 'package:papa_johns/app/domain/shared/enums/environment.dart';

abstract class Env {
  static bool get isDebug => const bool.fromEnvironment('isDebug');

  static String get baseUrl => const String.fromEnvironment('baseUrl');

  static String get bffUrl {
    if (Env.isDebug) {
      final environment = Environment.qa;
      return environment.bffUrl;
    }
    return Environment.prod.bffUrl;
  }

  static String get basicAuth => const String.fromEnvironment('basicAuth');

  static String get basicMappingAuth => const String.fromEnvironment('basicMappingAuth');

  static String get appDynamicsAppKey => const String.fromEnvironment('appDynamicsAppKey');

  static String get appDynamicsCollectorURL => const String.fromEnvironment('appDynamicsCollectorURL');

  static String get appDynamicsScreenshotURL => const String.fromEnvironment('appDynamicsScreenshotURL');

  static String get googlePayPublicKey => const String.fromEnvironment('googlePayPublicKey');

  static String get applePayMerchantIdentifier => const String.fromEnvironment('applePayMerchantIdentifier');
}
