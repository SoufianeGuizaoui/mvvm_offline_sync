import 'package:flutter/material.dart';
import '../data/local/database_helper.dart';
import '../data/models/products_model.dart';
import '../data/remote/api_service.dart';

class ProductListViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Product> _products = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _products = await _apiService.fetchProducts();
    } catch (e) {
      _errorMessage = "Could not fetch online products. Check connection.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadProduct(Product product) async {
    await DatabaseHelper.instance.insertProduct(product);
  }
}