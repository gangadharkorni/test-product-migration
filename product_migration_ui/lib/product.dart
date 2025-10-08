import 'dart:convert';

class Product {
  final Map<String, dynamic> _data;

  Product(this._data);

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(json);
  }

  String toJsonString() {
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(_data);
  }

  String? get id => _data['id'];
  String? get name => _data['name'];
}
