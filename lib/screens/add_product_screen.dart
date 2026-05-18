import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';

class AddProductScreen extends StatefulWidget {
  final String journeyId;
  const AddProductScreen({super.key, required this.journeyId});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildFakeStatusBar(),
          _buildAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _nameController,
                      cursorColor: const Color(0xFF00D1B2),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black),
                      decoration: const InputDecoration(
                        labelText: 'Product name',
                        labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w800),
                        hintText: 'Enter product name',
                        hintStyle: TextStyle(color: Colors.black26, fontWeight: FontWeight.normal),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF00000012), width: 1.5),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF00D1B2), width: 2.5),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Name is required';
                        return null;
                      },
                    ),
                    const SizedBox(height: 35),
                    TextFormField(
                      controller: _descController,
                      cursorColor: const Color(0xFF00D1B2),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black),
                      decoration: const InputDecoration(
                        labelText: 'Description (optional)',
                        labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w800),
                        hintText: 'Enter description',
                        hintStyle: TextStyle(color: Colors.black26, fontWeight: FontWeight.normal),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF00000012), width: 1.5),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF00D1B2), width: 2.5),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 40),
                    TextFormField(
                      controller: _priceController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      cursorColor: const Color(0xFF00D1B2),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black),
                      decoration: const InputDecoration(
                        labelText: 'Price',
                        labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w800),
                        hintText: 'Enter price',
                        hintStyle: TextStyle(color: Colors.black26, fontWeight: FontWeight.normal),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF00000012), width: 1.5),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF00D1B2), width: 2.5),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Price is required';
                        final parsed = double.tryParse(v.trim().replaceAll(',', '.'));
                        if (parsed == null) return 'Invalid price';
                        if (parsed < 0) return 'Price must be >= 0';
                        return null;
                      },
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: Consumer<ProductProvider>(
                        builder: (context, productProvider, _) {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00D1B2),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: productProvider.isLoading
                                ? null
                                : () async {
                                    if (!(_formKey.currentState?.validate() ?? false)) return;

                                    final name = _nameController.text.trim();
                                    final description = _descController.text.trim();
                                    final price = double.parse(_priceController.text.trim().replaceAll(',', '.'));

                                    await context.read<ProductProvider>().createProduct(
                                          journeyId: widget.journeyId,
                                          name: name,
                                          description: description.isEmpty ? null : description,
                                          price: price,
                                          image: 'assets/images/image.png',
                                        );

                                    if (!mounted) return;
                                    Navigator.pop(context);
                                  },
                            child: productProvider.isLoading
                                ? const SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : const Text('Save', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 5,
            width: 140,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFakeStatusBar() {
    return Container(
      padding: const EdgeInsets.only(top: 12, left: 35, right: 25, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text('9:41', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
          Row(
            children: [
              Icon(Icons.signal_cellular_alt, size: 18),
              SizedBox(width: 5),
              Icon(Icons.wifi, size: 18),
              SizedBox(width: 5),
              Icon(Icons.battery_full, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.close, size: 30, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          const Text('Add Product', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'DONE',
              style: TextStyle(color: Color(0xFF00D1B2), fontWeight: FontWeight.w900, fontSize: 17),
            ),
          ),
        ],
      ),
    );
  }
}

