import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_mobil/providers/products_providers.dart';

class ProductFormScreen extends StatefulWidget {
  final Map<String, dynamic>? product;

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(
      text: widget.product?['title'] ?? '',
    );
    _priceController = TextEditingController(
      text: widget.product?['price']?.toString() ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProviders>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.product == null ? "Crear producto" : "Editar producto",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Título"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Requerido" : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: "Precio"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? "Requerido" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final productData = {
                      "title": _titleController.text,
                      "price": double.tryParse(_priceController.text) ?? 0,
                    };

                    if (widget.product == null) {
                      await provider.addProduct(productData);
                    } else {
                      await provider.updateProduct(widget.product!['id']);
                    }

                    Navigator.pop(context);
                  }
                },
                child: Text(widget.product == null ? "Crear" : "Actualizar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
