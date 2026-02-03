import 'package:flutter/material.dart';
import 'package:quikbuy/models/category_model.dart';
import 'package:quikbuy/services/category_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryProvider with ChangeNotifier {
  final CategoryService _service = CategoryService();

  List<CategoryModel> _categories = [];
  bool _isLoading = false;

  List<CategoryModel> get categories => _categories;
  bool get isLoading => _isLoading;

 Future<void> loadCategories({int limit = 4}) async {
  _isLoading = true;
  notifyListeners();

  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("accessToken");
    if (token == null) throw Exception("No access token");

    final allCategories = await _service.fetchCategories(token: token);

    // ✅ TAKE ONLY REQUIRED ITEMS
    _categories = allCategories.take(limit).toList();
  } catch (e) {
    print("Category error: $e");
  }

  _isLoading = false;
  notifyListeners();
}

}
