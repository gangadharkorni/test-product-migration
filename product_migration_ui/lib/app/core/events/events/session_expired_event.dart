import 'package:equatable/equatable.dart';
import 'package:papa_johns/app/core/events/events/pj_event.dart';

class SessionExpiredEvent extends Equatable implements PJEvent {
  @override
  String get name => 'SessionExpiredEvent';

  @override
  List<Object?> get props => [name];
}
