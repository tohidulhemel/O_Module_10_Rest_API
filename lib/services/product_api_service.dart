// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductApiService {
  static const String baseUrl =
      'https://crud-api-ostad-live.onrender.com/api/v1';

  // GET - Read all products
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/ReadProduct'),
    );

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      final decoded = jsonDecode(response.body);

      if (decoded['status'] != 'success') {
        throw Exception('Failed to retrieve products');
      }

      final List<dynamic> data = decoded['data'];

      return data
          .map(
            (json) => Product.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    }

    throw Exception(
      'Failed to load products. '
      'Status code: ${response.statusCode}',
    );
  }

  // POST - Create a new product
  Future<void> createProduct({
    required String productName,
    required int productCode,
    required String img,
    required int qty,
    required double unitPrice,
    required double totalPrice,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/CreateProduct'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'ProductName': productName,
        'ProductCode': productCode,
        'Img': img,
        'Qty': qty,
        'UnitPrice': unitPrice,
        'TotalPrice': totalPrice,
      }),
    );

    print('CREATE STATUS: ${response.statusCode}');
    print('CREATE RESPONSE: ${response.body}');

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return;
    }

    throw Exception(
      'Failed to create product. '
      'Status code: ${response.statusCode}',
    );
  }
// POST - Update an existing product
Future<void> updateProduct({
  required String id,
  required String productName,
  required int productCode,
  required String img,
  required int qty,
  required double unitPrice,
  required double totalPrice,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/UpdateProduct/$id'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'ProductName': productName,
      'ProductCode': productCode,
      'Img': img,
      'Qty': qty,
      'UnitPrice': unitPrice,
      'TotalPrice': totalPrice,
    }),
  );

  print('UPDATE STATUS: ${response.statusCode}');
  print('UPDATE RESPONSE: ${response.body}');

  if (response.statusCode >= 200 &&
      response.statusCode < 300) {
    return;
  }

  throw Exception(
    'Failed to update product. '
    'Status code: ${response.statusCode}',
  );
}

// GET - Delete a product
Future<void> deleteProduct(String id) async {
  final response = await http.get(
    Uri.parse('$baseUrl/DeleteProduct/$id'),
  );

  print('DELETE STATUS: ${response.statusCode}');
  print('DELETE RESPONSE: ${response.body}');

  if (response.statusCode >= 200 &&
      response.statusCode < 300) {
    return;
  }

  throw Exception(
    'Failed to delete product. '
    'Status code: ${response.statusCode}',
  );
}

}