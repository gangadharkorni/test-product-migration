import 'package:json_annotation/json_annotation.dart';

enum EventName {
  @JsonValue('RewardCredit')
  rewardCredit('RewardCredit'),
  @JsonValue('Checkin')
  checkIn('Checkin'),
  @JsonValue('Redemption')
  redemption('Redemption'),
  @JsonValue('ExpiryEvent')
  expiryEvent('ExpiryEvent'),
  @JsonValue('Unknown')
  unknown('Unknown');

  const EventName(this.value);

  final String value;
}
