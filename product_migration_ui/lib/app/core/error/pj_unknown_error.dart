import 'package:papa_johns/app/core/dependencies/dependencies.dart';
import 'package:papa_johns/app/core/error/pj_error.dart';
import 'package:papa_johns/l10n/arb/app_localizations.dart';

class PJUnknownError extends PJError {
  PJUnknownError({required this.stackTrace})
    : super(errorMessage: G.isRegistered<AppLocalizations>() ? G<AppLocalizations>().defaultAppError : '');

  final StackTrace stackTrace;
}
