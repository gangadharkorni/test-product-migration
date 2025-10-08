import 'package:equatable/equatable.dart';
import 'package:papa_johns/app/core/events/events/pj_event.dart';

class DealSelectedEvent extends Equatable implements PJEvent {
  const DealSelectedEvent({required this.dealId, this.promotionCode, this.vendorRewardId, this.analyticsSource});

  final int dealId;
  final String? vendorRewardId;
  final String? promotionCode;
  final String? analyticsSource;

  @override
  String get name => 'DealSelectedEvent';

  @override
  List<Object?> get props => [name, dealId, promotionCode, vendorRewardId, analyticsSource];
}
