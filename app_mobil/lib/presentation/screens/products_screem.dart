import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_mobil/providers/products_providers.dart';
import 'package:app_mobil/presentation/screens/product_form_screem.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProviders>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : provider.products.isEmpty
          ? const Center(child: Text("No hay productos"))
          : ListView.builder(
              itemCount: provider.products.length,
              itemBuilder: (context, index) {
                final product = provider.products[index];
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

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductFormScreen(product: product),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          provider.deleteProduct(product['id']);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Producto eliminado")),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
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
