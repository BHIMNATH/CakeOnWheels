import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/cake_model.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_state_provider.dart';

class AddCakeModal extends StatefulWidget {
  const AddCakeModal({super.key});

  @override
  State<AddCakeModal> createState() => _AddCakeModalState();
}

class _AddCakeModalState extends State<AddCakeModal> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  final _deliveryTimeController = TextEditingController(text: '25-35 mins');
  
  String _selectedCategory = 'Birthday';
  bool _isBestseller = false;
  
  // Quick image preset options for convenience
  final List<String> _presetImages = [
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1535141192574-5d4897c13136?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1587314168485-3236d6710814?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?auto=format&fit=crop&w=800&q=80',
  ];
  
  late String _selectedImageUrl;

  @override
  void initState() {
    super.initState();
    _selectedImageUrl = _presetImages[0];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descController.dispose();
    _deliveryTimeController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final appState = Provider.of<AppStateProvider>(context, listen: false);
    final price = double.tryParse(_priceController.text.trim()) ?? 25.0;

    final newCake = Cake(
      id: 'c_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      bakeryName: 'Sweet Artisan Bakery',
      price: price,
      rating: 5.0,
      reviewsCount: 1,
      imageUrl: _selectedImageUrl,
      description: _descController.text.trim().isEmpty
          ? 'Freshly baked artisanal specialty cake crafted with premium ingredients.'
          : _descController.text.trim(),
      category: _selectedCategory,
      weightOptions: const [0.5, 1.0, 2.0],
      isBestseller: _isBestseller,
      deliveryTime: _deliveryTimeController.text.trim().isEmpty ? '25-35 mins' : _deliveryTimeController.text.trim(),
      tags: [_selectedCategory, 'Fresh Baked'],
    );

    appState.addCake(newCake);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${newCake.title}" successfully added to Bakery Inventory!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.bgDark : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.cake, color: AppTheme.primaryBerry),
                        SizedBox(width: 8),
                        Text(
                          'Add New Cake Listing',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 12),

                // Title Input
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'Cake Title *',
                    hintText: 'e.g. Raspberry Cream Mousse',
                    prefixIcon: const Icon(Icons.title),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a cake title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Price and Category Row
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          labelText: 'Price (\$) *',
                          hintText: '29.99',
                          prefixIcon: const Icon(Icons.attach_money),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter price';
                          }
                          if (double.tryParse(value.trim()) == null) {
                            return 'Invalid price';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCategory,
                        decoration: InputDecoration(
                          labelText: 'Category',
                          prefixIcon: const Icon(Icons.category),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        items: ['Birthday', 'Wedding', 'Cupcakes', 'Vegan', 'Custom']
                            .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedCategory = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Delivery Time
                TextFormField(
                  controller: _deliveryTimeController,
                  decoration: InputDecoration(
                    labelText: 'Estimated Delivery Time',
                    hintText: 'e.g. 30-40 mins',
                    prefixIcon: const Icon(Icons.access_time),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 14),

                // Description
                TextFormField(
                  controller: _descController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: 'Cake Description',
                    hintText: 'Describe flavors, ingredients, dietary details...',
                    prefixIcon: const Icon(Icons.description),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),

                // Select Preset Photo
                const Text(
                  'Select Photo:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 64,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _presetImages.length,
                    itemBuilder: (context, index) {
                      final url = _presetImages[index];
                      final isSelected = url == _selectedImageUrl;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedImageUrl = url),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? AppTheme.primaryBerry : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(9),
                            child: Image.network(url, width: 60, height: 60, fit: BoxFit.cover),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),

                // Bestseller Checkbox
                CheckboxListTile(
                  title: const Text('Mark as Bestseller ✨'),
                  value: _isBestseller,
                  activeColor: AppTheme.primaryBerry,
                  contentPadding: EdgeInsets.zero,
                  onChanged: (val) => setState(() => _isBestseller = val ?? false),
                ),
                const SizedBox(height: 16),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: const Text(
                      'Publish Cake Listing',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryBerry,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
