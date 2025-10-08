import 'package:papa_johns/app/core/dependencies/dependencies.dart';
import 'package:papa_johns/app/core/events/pj_event_bus.dart';

void registerGeneralDependencies() {
  G
    .registerSingleton<PJEventBus>(PJEventBus());
}
