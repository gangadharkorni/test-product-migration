import 'product.dart';

class HierarchyProductComparison {
  final Product source;
  final Product? destination;

  HierarchyProductComparison({required this.source, this.destination});

  factory HierarchyProductComparison.fromJson(Map<String, dynamic> json) {
    return HierarchyProductComparison(
      source: Product.fromJson(json['source']),
      destination: json['destination'] != null ? Product.fromJson(json['destination']) : null,
    );
  }
}
