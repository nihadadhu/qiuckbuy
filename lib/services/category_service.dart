import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quikbuy/models/category_model.dart';

class CategoryService {
  static const baseUri = "https://flutterapi-ai91.onrender.com/api/v1";

  Future<List<CategoryModel>> fetchCategories({required String token}) async {
    final response = await http.get(
      Uri.parse("$baseUri/category"),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      // Handles both List and { data: [] }
      final List<dynamic> data = decoded is List ? decoded : decoded['data'];

      return data
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception("Failed to fetch categories: ${response.statusCode}");
    }
  }
}
