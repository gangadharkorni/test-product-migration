import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:papa_johns/hierarchy_product_comparison.dart';
import 'package:papa_johns/product.dart';
import 'package:papa_johns/product_node.dart';

class ProductComparison {
  final String sourceProductJson;
  final String? destinationProductJson;

  ProductComparison({required this.sourceProductJson, this.destinationProductJson});
}

class ProductService {
  static const String _baseUrl = '/api/v1';
  static const _storage = FlutterSecureStorage();

  static Future<Map<String, String>> _getHeaders() async {
    final token = await _storage.read(key: 'auth_token');
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static Future<ProductComparison> compareProduct(String id, String sourceEnv, String destEnv) async {
    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$_baseUrl/comparison/$id?sourceEnv=$sourceEnv&destEnv=$destEnv'), headers: headers);

    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);
      var encoder = const JsonEncoder.withIndent('  ');

      var sourceProductJson = encoder.convert(responseBody['source']);
      var destinationProductJson = responseBody['destination'] != null
          ? encoder.convert(responseBody['destination'])
          : null;

      return ProductComparison(
        sourceProductJson: sourceProductJson,
        destinationProductJson: destinationProductJson,
      );
    } else {
      throw Exception('Failed to compare product: ${response.statusCode}');
    }
  }

  static Future<void> migrateProduct(String id, String sourceEnv, String destEnv) async {
    final headers = await _getHeaders();
    final response = await http.post(Uri.parse('$_baseUrl/migrations/products/$id?sourceEnv=$sourceEnv&destEnv=$destEnv'), headers: headers);

    if (response.statusCode != 200) {
      throw Exception('Failed to migrate product: ${response.statusCode}');
    }
  }

  static Future<Map<String, dynamic>> getUser() async {
    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$_baseUrl/user'), headers: headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to get user: ${response.statusCode}');
    }
  }

  Future<ProductNode> getProductNode(String id, String environment) async {
    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$_baseUrl/hierarchy/products/$id?environment=$environment'), headers: headers);

    if (response.statusCode == 200) {
      return ProductNode.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load product node');
    }
  }

  Future<List<ProductNode>> getChildren(String parentId, String environment) async {
    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$_baseUrl/hierarchy/products/$parentId/children?environment=$environment'), headers: headers);

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => ProductNode.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load children');
    }
  }

  static Future<List<HierarchyProductComparison>> compareHierarchy(String rootProductId, String sourceEnv, String destEnv) async {
    final headers = await _getHeaders();
    final body = jsonEncode({
      'rootProductId': rootProductId,
      'sourceEnv': sourceEnv,
      'destEnv': destEnv,
    });

    final response = await http.post(Uri.parse('$_baseUrl/hierarchy/compare'), headers: headers, body: body);

    if (response.statusCode == 200) {
      List<dynamic> responseBody = jsonDecode(response.body);
      return responseBody.map((item) => HierarchyProductComparison.fromJson(item)).toList();
    } else {
      throw Exception('Failed to compare hierarchy: ${response.statusCode}');
    }
  }
}
