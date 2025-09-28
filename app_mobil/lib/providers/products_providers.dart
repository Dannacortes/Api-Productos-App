import 'package:flutter/material.dart';
import 'package:app_mobil/services/api_service.dart';

class ProductsProviders extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Map<String, dynamic>> _products = [];
  bool _loading = false;

  List<Map<String, dynamic>> get products => _products;
  bool get loading => _loading;

  Future<void> fetchProducts() async {
    _loading = true;
    notifyListeners();

    _products = await _api.getProducts();

    _loading = false;
    notifyListeners();
  }

  Future<void> addProduct(Map<String, dynamic> product) async {
    final newProduct = await _api.createProduct(product);

    _products.add(newProduct);
    notifyListeners();
  }

  Future<void> updateProduct(Map<String, dynamic> product) async {
    final updated = await _api.updateProduct(product);

    final index = _products.indexWhere(
      (element) => element['id'] == updated['id'],
    );
    if (index != -1) {
      _products[index] = updated;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(int id) async {
    await _api.deleteProduct(id);

    _products.removeWhere((element) => element['id'] == id);
    notifyListeners();
  }
}
