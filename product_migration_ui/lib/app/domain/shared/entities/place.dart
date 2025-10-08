import 'package:equatable/equatable.dart';

class Place extends Equatable {
  const Place({
    required this.placeId,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.zipCode,
  });

  final String placeId;
  final double? latitude;
  final double? longitude;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? zipCode;

  @override
  List<Object?> get props => [placeId];

  @override
  String toString() => 'placeId: $placeId';
}
