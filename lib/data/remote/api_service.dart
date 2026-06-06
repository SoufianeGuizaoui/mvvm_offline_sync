import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/products_model.dart';

class ApiService {
  final String _baseUrl = "https://fakestoreapi.com/products?limit=10";

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => Product.fromJson(item)).toList();
      } else {
        throw Exception("Failed to load products from API");
      }
    } catch (e) {
      throw Exception("Error fetching data: $e");
    }
  }
}