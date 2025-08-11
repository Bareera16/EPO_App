import 'dart:typed_data';
import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:epo_design/services/api_service.dart';

class SellCreditsDialog extends StatefulWidget {
  const SellCreditsDialog({super.key});

  @override
  State<SellCreditsDialog> createState() => _SellCreditsDialogState();
}

class _SellCreditsDialogState extends State<SellCreditsDialog> {
  final _formKey = GlobalKey<FormState>();
  final _calculatorFormKey = GlobalKey<FormState>();

  String? selectedActivityType;
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _calculatedCreditsController = TextEditingController();
  final TextEditingController _sellCreditsController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _bankController = TextEditingController();

  Uint8List? _webImage;
  String? _imageName;
  String? _imagePath; // mobile path
  final ImagePicker _picker = ImagePicker();

  final Map<String, double> _rates = {
    'tree_planting': 0.022,
    'electricity': 0.000475,
    'transportation': 0.239,
    'shipping': 0.08,
    'solar_installation': 0.15,
  };

  final List<String> _activityTypes = [
    'tree_planting',
    'electricity',
    'transportation',
    'shipping',
    'solar_installation',
  ];

  @override
  void dispose() {
    _quantityController.dispose();
    _unitController.dispose();
    _calculatedCreditsController.dispose();
    _sellCreditsController.dispose();
    _contactController.dispose();
    _bankController.dispose();
    super.dispose();
  }

  void _calculateCredits() {
    if (selectedActivityType == null || _quantityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields with valid values.')),
      );
      return;
    }

    final quantity = double.tryParse(_quantityController.text);
    if (quantity == null || quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid quantity.')),
      );
      return;
    }

    final rate = _rates[selectedActivityType!] ?? 0;
    final credits = (quantity * rate).toStringAsFixed(3);

    setState(() {
      _calculatedCreditsController.text = credits;
    });
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        if (kIsWeb) {
          final bytes = await image.readAsBytes();
          setState(() {
            _webImage = bytes;
            _imageName = image.name;
          });
        } else {
          setState(() {
            _imagePath = image.path;
            _imageName = image.name;
          });
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  Future<void> _submitSellRequest() async {
    if (_formKey.currentState!.validate()) {
      final hasImage = kIsWeb ? _webImage != null : _imagePath != null;
      if (!hasImage) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please upload a verification image')),
        );
        return;
      }
      final api = ApiService();
      final result = await api.submitSellRequest(
        activityType: selectedActivityType!,
        quantity: double.parse(_quantityController.text.trim()),
        unit: _unitController.text.trim(),
        calculatedCredits: double.tryParse(_calculatedCreditsController.text.trim()) ?? 0,
        creditsToSell: double.parse(_sellCreditsController.text.trim()),
        contactDetails: _contactController.text.trim(),
        bankDetails: _bankController.text.trim(),
        webImageBytes: kIsWeb ? _webImage : null,
        imagePath: kIsWeb ? null : _imagePath,
        imageFilename: _imageName,
      );
      if (!mounted) return;
      if (result.ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sell request submitted successfully!')),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to submit: ${result.error}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Sell Carbon Credits',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF507d54),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black),
                      ),
                      child: Form(
                        key: _calculatorFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Calculate Carbon Credits',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              value: selectedActivityType,
                              decoration: const InputDecoration(
                                labelText: 'Activity Type',
                                border: OutlineInputBorder(),
                              ),
                              items: _activityTypes.map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value.replaceAll('_', ' ').toUpperCase()),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedActivityType = newValue;
                                });
                              },
                              validator: (value) => (value == null || value.isEmpty) ? 'Please select an activity type' : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _quantityController,
                              decoration: const InputDecoration(
                                labelText: 'Quantity',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Please enter quantity';
                                if (double.tryParse(value) == null) return 'Please enter a valid number';
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _unitController,
                              decoration: const InputDecoration(
                                labelText: 'Unit',
                                hintText: 'e.g., trees, kWh, liters',
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) => (value == null || value.isEmpty) ? 'Please enter unit' : null,
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _calculateCredits,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF507d54),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                                child: const Text('Calculate', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _calculatedCreditsController,
                              decoration: const InputDecoration(
                                labelText: 'Total Credits',
                                border: OutlineInputBorder(),
                              ),
                              readOnly: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.black),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Sell Your Credits',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _sellCreditsController,
                              decoration: const InputDecoration(
                                labelText: 'Credits to Sell',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Please enter credits to sell';
                                if (double.tryParse(value) == null) return 'Please enter a valid number';
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Upload EPO Verification Image',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                GestureDetector(
                                  onTap: _pickImage,
                                  child: Container(
                                    width: double.infinity,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: ((kIsWeb ? _webImage != null : _imagePath != null))
                                        ? ClipRRect(
                                            borderRadius: BorderRadius.circular(8),
                                            child: kIsWeb
                                                ? Image.memory(_webImage!, fit: BoxFit.cover)
                                                : Image.file(File(_imagePath!), fit: BoxFit.cover),
                                          )
                                        : const Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.upload_file, size: 50, color: Colors.black),
                                              SizedBox(height: 8),
                                              Text('Tap to upload image', style: TextStyle(color: Colors.black, fontSize: 16)),
                                              Text('or drag and drop', style: TextStyle(color: Colors.black54, fontSize: 12)),
                                            ],
                                          ),
                                  ),
                                ),
                                if ((kIsWeb ? _webImage != null : _imagePath != null)) ...[
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.check_circle, color: Colors.green, size: 20),
                                      const SizedBox(width: 8),
                                      const Expanded(
                                        child: Text('Image uploaded successfully', style: TextStyle(color: Colors.green, fontSize: 14)),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            if (kIsWeb) {
                                              _webImage = null;
                                              _imageName = null;
                                            } else {
                                              _imagePath = null;
                                              _imageName = null;
                                            }
                                          });
                                        },
                                        child: const Text('Remove', style: TextStyle(color: Colors.red)),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _contactController,
                              decoration: const InputDecoration(
                                labelText: 'Contact Details',
                                hintText: 'Phone, Email, etc.',
                                border: OutlineInputBorder(),
                              ),
                              maxLines: 3,
                              validator: (value) => (value == null || value.isEmpty) ? 'Please enter contact details' : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _bankController,
                              decoration: const InputDecoration(
                                labelText: 'Bank Details',
                                hintText: 'Bank name, IBAN, etc.',
                                border: OutlineInputBorder(),
                              ),
                              maxLines: 3,
                              validator: (value) => (value == null || value.isEmpty) ? 'Please enter bank details' : null,
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _submitSellRequest,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green.shade700,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                                child: const Text('Submit Sell Request', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}