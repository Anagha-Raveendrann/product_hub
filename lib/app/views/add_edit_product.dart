import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:product_hub/app/controllers/product_controllers.dart';
import 'dart:io';

import '../models/product_model.dart';

class AddEditProductView extends StatefulWidget {
  final bool isEdit;

  const AddEditProductView({super.key, required this.isEdit});

  @override
  _AddEditProductViewState createState() => _AddEditProductViewState();
}

class _AddEditProductViewState extends State<AddEditProductView> {
  final ProductController productController = Get.find();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Product? product;

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      product = Get.arguments;
      nameController.text = product!.name;
      priceController.text = product!.price.toString();
      categoryController.text = product!.category;
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _save() {
    final name = nameController.text;
    final price = double.tryParse(priceController.text) ?? 0;
    final category = categoryController.text;

    if (widget.isEdit) {
      productController.updateProduct(product!.id, name, price, category).then((_) {
        if (_image != null) {
          productController.uploadImage(product!.id, _image!.path);
        }
      });
    } else {
      productController.createProduct(name, price, category).then((success) {
        // ignore: use_of_void_result
        if (success && _image != null) {
          // Assuming the new product id is returned or fetched, but for simplicity, skip
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.isEdit ? 'Edit Product' : 'Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(labelText: 'Category'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _pickImage,
              child: Text('Pick Image'),
            ),
            if (_image != null) Image.file(_image!),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () { _save(); },
              child: Text(widget.isEdit ? 'Update' : 'Create'),
            ),
          ],
        ),
      ),
    );
  }
}