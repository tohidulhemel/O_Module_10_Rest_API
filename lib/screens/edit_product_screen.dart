import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_api_service.dart';

class EditProductScreen extends StatefulWidget {
  final Product product;

  const EditProductScreen({
    super.key,
    required this.product,
  });

  @override
  State<EditProductScreen> createState() =>
      _EditProductScreenState();
}

class _EditProductScreenState
    extends State<EditProductScreen> {
  final ProductApiService _apiService =
      ProductApiService();

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController
      _productNameController;

  late final TextEditingController
      _productCodeController;

  late final TextEditingController
      _imageController;

  late final TextEditingController _qtyController;

  late final TextEditingController
      _unitPriceController;

  late final TextEditingController
      _totalPriceController;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _productNameController =
        TextEditingController(
      text: widget.product.productName,
    );

    _productCodeController =
        TextEditingController(
      text: widget.product.productCode.toString(),
    );

    _imageController =
        TextEditingController(
      text: widget.product.img,
    );

    _qtyController =
        TextEditingController(
      text: widget.product.qty.toString(),
    );

    _unitPriceController =
        TextEditingController(
      text: widget.product.unitPrice.toString(),
    );

    _totalPriceController =
        TextEditingController(
      text: widget.product.totalPrice.toString(),
    );
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _productCodeController.dispose();
    _imageController.dispose();
    _qtyController.dispose();
    _unitPriceController.dispose();
    _totalPriceController.dispose();

    super.dispose();
  }

  Future<void> _updateProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await _apiService.updateProduct(
        id: widget.product.id,
        productName:
            _productNameController.text.trim(),
        productCode: int.parse(
          _productCodeController.text.trim(),
        ),
        img: _imageController.text.trim(),
        qty: int.parse(
          _qtyController.text.trim(),
        ),
        unitPrice: double.parse(
          _unitPriceController.text.trim(),
        ),
        totalPrice: double.parse(
          _totalPriceController.text.trim(),
        ),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(backgroundColor: Colors.blue,
          content: Text(
            'Product updated successfully!',
            
            style: TextStyle(fontWeight: FontWeight.w700) , 
          ),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update product: $e',
          ),
        ),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  String? _requiredValidator(
    String? value,
    String fieldName,
  ) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  String? _numberValidator(
    String? value,
    String fieldName,
  ) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    if (double.tryParse(value.trim()) == null) {
      return 'Enter a valid number';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Product',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildTextField(
                controller:
                    _productNameController,
                label: 'Product Name',
                hint: 'Enter product name',
                validator: (value) =>
                    _requiredValidator(
                  value,
                  'Product name',
                ),
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller:
                    _productCodeController,
                label: 'Product Code',
                hint: 'Enter product code',
                keyboardType:
                    TextInputType.number,
                validator: (value) =>
                    _numberValidator(
                  value,
                  'Product code',
                ),
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _imageController,
                label: 'Image URL',
                hint: 'Enter image URL',
                keyboardType:
                    TextInputType.url,
                validator: (value) =>
                    _requiredValidator(
                  value,
                  'Image URL',
                ),
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _qtyController,
                label: 'Quantity',
                hint: 'Enter quantity',
                keyboardType:
                    TextInputType.number,
                validator: (value) =>
                    _numberValidator(
                  value,
                  'Quantity',
                ),
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller:
                    _unitPriceController,
                label: 'Unit Price',
                hint: 'Enter unit price',
                keyboardType:
                    const TextInputType
                        .numberWithOptions(
                  decimal: true,
                ),
                validator: (value) =>
                    _numberValidator(
                  value,
                  'Unit price',
                ),
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller:
                    _totalPriceController,
                label: 'Total Price',
                hint: 'Enter total price',
                keyboardType:
                    const TextInputType
                        .numberWithOptions(
                  decimal: true,
                ),
                validator: (value) =>
                    _numberValidator(
                  value,
                  'Total price',
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed:
                      _isLoading
                          ? null
                          : _updateProduct,
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'UPDATE PRODUCT',
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(12),
        ),
      ),
    );
  }
}