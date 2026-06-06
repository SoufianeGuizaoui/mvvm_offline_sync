import 'package:flutter/material.dart';
import '../data/local/database_helper.dart';
import '../data/models/products_model.dart';

class DownloadedProductsViewModel extends ChangeNotifier {
  List<Product> _downloadedProducts = [];
  bool _isLoading = false;

  List<Product> get downloadedProducts => _downloadedProducts;
  bool get isLoading => _isLoading;

  Future<void> loadDownloadedProducts() async {
    _isLoading = true;
    notifyListeners();

    _downloadedProducts = await DatabaseHelper.instance.fetchDownloadedProducts();
    
    _isLoading = false;
    notifyListeners();
  }
}