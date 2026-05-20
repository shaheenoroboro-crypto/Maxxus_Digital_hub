import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shopping_app/Model/ProductModels.dart';

class ProductApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  /// Fetch all products
  static Future<List<ProductModel>> fetchAllProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((e) => ProductModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load products (${response.statusCode})');
  }

  /// Fetch products by category
  static Future<List<ProductModel>> fetchByCategory(String category) async {
    final response = await http
        .get(Uri.parse('$_baseUrl/products/category/$category'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((e) => ProductModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load category products (${response.statusCode})');
  }

  /// Fetch all categories
  static Future<List<String>> fetchCategories() async {
    final response =
        await http.get(Uri.parse('$_baseUrl/products/categories'));
    if (response.statusCode == 200) {
      final List<dynamic> json_ = json.decode(response.body);
      return json_.map((e) => e.toString()).toList();
    }
    throw Exception('Failed to load categories (${response.statusCode})');
  }
}
