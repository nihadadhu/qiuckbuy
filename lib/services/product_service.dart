import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quikbuy/models/product_model.dart';

class ProductService {
  static const baseUri = "https://flutterapi-ai91.onrender.com/api/v1";

  Future<List<ProductModel>> fetchByCategory({
    required String categoryId,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse("$baseUri/products?category=$categoryId"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List data = decoded['data'];
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch products");
    }
  }
}
