import 'package:get_it/get_it.dart';
import 'package:papa_johns/app/core/dependencies/general_dependencies.dart';

final G = GetIt.instance;

Future<void> registerDependencies() async {
  registerGeneralDependencies();
}
