import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_mobil/providers/products_providers.dart';
import 'package:app_mobil/presentation/screens/product_form_screem.dart';
import 'package:app_mobil/components/searchBar.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _query = "";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProviders>(context);

    final filteredProducts = provider.products.where((product) {
      final title = (product['title'] ?? "").toString().toLowerCase();
      return title.contains(_query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SearchBar(
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),

          Expanded(
            child: provider.loading
                ? const Center(child: CircularProgressIndicator())
                : filteredProducts.isEmpty
                ? const Center(child: Text("No hay productos"))
                : ListView.builder(
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return ListTile(
                        leading: product['thumbnail'] != null
                            ? Image.network(
                                product['thumbnail'],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.image_not_supported),
                        title: Text(product['title'] ?? "Sin nombre"),
                        subtitle: Text(
                          product['price'] != null
                              ? "\$${product['price']}"
                              : "Sin precio",
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProductFormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
