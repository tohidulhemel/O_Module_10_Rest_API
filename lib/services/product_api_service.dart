import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductApiService {
  static const String baseUrl =
      'https://crud-api-ostad-live.onrender.com/api/v1';

  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/ReadProduct'),
    );

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      final decoded = jsonDecode(response.body);

      print('GET RESPONSE: $decoded');

      if (decoded is List) {
        return decoded
            .map(
              (json) => Product.fromJson(
                json as Map<String, dynamic>,
              ),
            )
            .toList();
      }

      if (decoded is Map<String, dynamic>) {
        final data = decoded['data'];

        if (data is List) {
          return data
              .map(
                (json) => Product.fromJson(
                  json as Map<String, dynamic>,
                ),
              )
              .toList();
        }
      }

      throw Exception('Unexpected response format');
    }

    throw Exception(
      'Failed to load products. Status code: ${response.statusCode}',
    );
  }
}