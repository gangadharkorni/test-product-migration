class ProductNode {
  final String id;
  final String name;
  final String objectType;
  final bool hasChildren;
  List<ProductNode> children = [];
  bool isExpanded = false;

  ProductNode({required this.id, required this.name, required this.objectType, required this.hasChildren});

  factory ProductNode.fromJson(Map<String, dynamic> json) {
    return ProductNode(
      id: json['id'],
      name: json['name'],
      objectType: json['objectType'],
      hasChildren: json['hasChildren'],
    );
  }
}
