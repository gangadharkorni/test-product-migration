import 'package:equatable/equatable.dart';
import 'package:papa_johns/app/core/events/events/pj_event.dart';

class ApplyPromoCodeEvent extends Equatable implements PJEvent {
  const ApplyPromoCodeEvent({required this.promoCode});

  final String promoCode;

  @override
  String get name => 'ApplyPromoCodeEvent';

  @override
  List<Object?> get props => [name, promoCode];
}
