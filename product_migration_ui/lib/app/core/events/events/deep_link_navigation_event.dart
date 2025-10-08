import 'package:equatable/equatable.dart';
import 'package:papa_johns/app/core/events/events/pj_event.dart';

class DeepLinkNavigationEvent extends Equatable implements PJEvent {
  const DeepLinkNavigationEvent({required this.uri});

  final Uri uri;

  @override
  String get name => 'DeepLinkNavigationEvent';

  @override
  List<Object?> get props => [name, uri];
}
