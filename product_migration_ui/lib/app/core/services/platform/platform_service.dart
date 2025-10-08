import 'package:papa_johns/app/core/utils/pj_platform_utils.dart';

class PlatformService {
  bool isIOS() => PJPlatformUtils.isIOS;

  bool isAndroid() => PJPlatformUtils.isAndroid;
}
