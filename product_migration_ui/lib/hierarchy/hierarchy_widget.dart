import 'package:flutter/material.dart';
import 'package:papa_johns/product_service.dart';
import '../product_node.dart';

class ProductHierarchyWidget extends StatefulWidget {
  final String rootProductId;
  final String environment;
  final Function(String) onLeafNodeSelected;

  const ProductHierarchyWidget({Key? key, required this.rootProductId, required this.environment, required this.onLeafNodeSelected}) : super(key: key);

  @override
  _ProductHierarchyWidgetState createState() => _ProductHierarchyWidgetState();
}

class _ProductHierarchyWidgetState extends State<ProductHierarchyWidget> {
  final ProductService _service = ProductService();
  ProductNode? _rootNode;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRootNode();
  }

  Future<void> _loadRootNode() async {
    try {
      final node = await _service.getProductNode(widget.rootProductId, widget.environment);
      setState(() {
        _rootNode = node;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(child: Text('Error: $_error'));
    }
    if (_rootNode == null) {
      return const Center(child: Text('No product found.'));
    }
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: _buildNodeTile(_rootNode!, 0),
      ),
    );
  }

  Widget _buildNodeTile(ProductNode node, [double indentation = 0]) {
    final subtitle = Text('ID: ${node.id} | Type: ${node.objectType}', style: const TextStyle(fontSize: 12.0, color: Colors.grey));

    if (!node.hasChildren) {
      return Padding(
        padding: EdgeInsets.only(left: indentation),
        child: ListTile(
          onTap: () => widget.onLeafNodeSelected(node.id),
          title: Text(node.name, style: const TextStyle(fontSize: 14.0)),
          subtitle: subtitle,
          leading: const Icon(Icons.circle_outlined, size: 16),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(left: indentation),
      child: ExpansionTile(
        key: PageStorageKey(node.id), // To preserve expansion state
        title: Text(node.name, style: const TextStyle(fontSize: 14.0)),
        subtitle: subtitle,
        leading: Icon(node.isExpanded ? Icons.folder_open : Icons.folder_outlined),
        children: node.children.isEmpty
            ? [const Padding(padding: EdgeInsets.only(left: 16.0), child: CircularProgressIndicator())]
            : node.children.map((child) => _buildNodeTile(child, indentation + 16)).toList(),
        onExpansionChanged: (isExpanded) {
          if (isExpanded && node.children.isEmpty) {
            _loadChildren(node);
          }
          setState(() {
            node.isExpanded = isExpanded;
          });
        },
        initiallyExpanded: node.isExpanded,
      ),
    );
  }

  Future<void> _loadChildren(ProductNode node) async {
    try {
      final children = await _service.getChildren(node.id, widget.environment);
      setState(() {
        node.children = children;
      });
    } catch (e) {
      // Handle error appropriately in a real app
      print('Failed to load children for ${node.id}: $e');
      // Maybe show a snackbar or set an error state on the node itself
    }
  }
}
