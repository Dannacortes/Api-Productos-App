import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://dummyjson.com/products";

  Future<List<Map<String, dynamic>>> getProducts() async {
    final url = Uri.parse(baseUrl);
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return List<Map<String, dynamic>>.from(data['products']);
    } else {
      throw Exception("Error en el GET: ${response.statusCode}");
    }
  }

  Future<Map<String, dynamic>> createProduct(
    Map<String, dynamic> product,
  ) async {
    final url = Uri.parse("$baseUrl/add");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(product),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      throw Exception("Error en el POST: ${response.statusCode}");
    }
  }

  Future<Map<String, dynamic>> updateProduct(
    Map<String, dynamic> product,
  ) async {
    final url = Uri.parse("$baseUrl/${product['id']}");
    final response = await http.put(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(product),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Error en el PUT: ${response.statusCode}");
    }
  }

  Future<void> deleteProduct(int id) async {
    final url = Uri.parse("$baseUrl/$id");
    final response = await http.delete(url);

    if (response.statusCode != 200) {
      throw Exception("Error en el DELETE: ${response.statusCode}");
    }
  }
}
