import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.model.dart';
import '../viewmodels/product.viewmodel.dart';

class ProductFormView extends StatefulWidget {
  final Product? product;

  const ProductFormView({super.key, this.product});

  @override
  _ProductFormViewState createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  late TextEditingController _titleController;
  late TextEditingController _priceController;
  late TextEditingController _descriptionController;
  late TextEditingController _categoryController;
  late TextEditingController _imageController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.product?.title ?? '');
    _priceController = TextEditingController(text: widget.product?.price.toString() ?? '');
    _descriptionController = TextEditingController(text: widget.product?.description ?? '');
    _categoryController = TextEditingController(text: widget.product?.category ?? '');
    _imageController = TextEditingController(text: widget.product?.image ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _saveProduct() {
    final title = _titleController.text;
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final description = _descriptionController.text;
    final category = _categoryController.text;
    final image = _imageController.text;

    if (title.isEmpty || category.isEmpty) {
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Title and Category are required")));
       return;
    }

    final newProduct = Product(
      id: widget.product?.id,
      title: title,
      price: price,
      description: description,
      category: category,
      image: image,
      rating: widget.product?.rating
    );

    final viewModel = Provider.of<ProductViewModel>(context, listen: false);

    if (widget.product == null) {
      viewModel.addProduct(newProduct);
    } else {
      if (widget.product!.id != null) {
        viewModel.updateProduct(widget.product!.id!, newProduct);
      }
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Create Product' : 'Edit Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(controller: _titleController, decoration: InputDecoration(labelText: 'Title')),
              TextField(controller: _priceController, decoration: InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
              TextField(controller: _descriptionController, decoration: InputDecoration(labelText: 'Description'), maxLines: 3),
              TextField(controller: _categoryController, decoration: InputDecoration(labelText: 'Category')),
              TextField(controller: _imageController, decoration: InputDecoration(labelText: 'Image URL')),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16)
                ),
                child: Text('Save Product'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
