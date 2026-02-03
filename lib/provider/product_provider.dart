import 'package:flutter/material.dart';
import 'package:quikbuy/models/product_model.dart';
import 'package:quikbuy/services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _service = ProductService();

  List<ProductModel> _products = [];
  bool _isLoading = false;

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchByCategory(String categoryId, String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _service.fetchByCategory(
        categoryId: categoryId,
        token: token,
      );
    } catch (e) {
      _products = [];
    }

    _isLoading = false;
    notifyListeners();
  }
}
