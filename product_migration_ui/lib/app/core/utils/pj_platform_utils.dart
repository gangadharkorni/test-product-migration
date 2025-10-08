import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';

abstract class PJPlatformUtils {
  static String get platformName => isAndroid ? 'Android' : 'iOS';

  static Country getCountry() => Country.unitedStates;

  static String get clientApp {
    if (isWeb) {
      return 'WEB';
    }
    return isAndroid ? 'ANDROID' : 'IPHONE';
  }

  static String get localeName {
    if (isWeb) {
      return 'en_US';
    }
    return Platform.localeName;
  }

  static bool get isDebug => kDebugMode;

  static bool get isIOS => Platform.isIOS;

  static bool get isAndroid => Platform.isAndroid;

  static bool get isWeb => kIsWeb;
}
