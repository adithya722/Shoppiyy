import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  static Future<List<String>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/products/categories'));
    return List<String>.from(json.decode(response.body));
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    final url = category == 'all'
        ? '$baseUrl/products'
        : '$baseUrl/products/category/$category';
    final response = await http.get(Uri.parse(url));
    final List data = json.decode(response.body);
    return data.map((json) => Product.fromJson(json)).toList();
  }

  static Future<Product> getProductById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));
    return Product.fromJson(json.decode(response.body));
  }
}