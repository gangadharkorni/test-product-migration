import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:papa_johns/l10n/l10n.dart';

enum OrderType {
  @JsonValue('DELIVERY')
  delivery('Delivery', 'DELIVERY'),
  @JsonValue('CARRYOUT')
  carryout('Carryout', 'CARRYOUT');

  const OrderType(this.value, this.type);

  final String value;
  final String type;

  static OrderType? getOrderTypeFromString(String orderTypeString) =>
      OrderType.values.firstWhereOrNull((orderType) => orderType.value == orderTypeString || orderType.type == orderTypeString);

  String getLocalizedValue(BuildContext context) {
    final l10n = context.l10n;
    switch (this) {
      case OrderType.delivery:
        return l10n.delivery;
      case OrderType.carryout:
        return l10n.carryout;
    }
  }
}
