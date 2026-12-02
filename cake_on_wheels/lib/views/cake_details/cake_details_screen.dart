import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/theme/app_theme.dart';

class CakeDetailsScreen extends StatefulWidget {
  final String cakeId;

  const CakeDetailsScreen({super.key, required this.cakeId});

  @override
  State<CakeDetailsScreen> createState() => _CakeDetailsScreenState();
}

class _CakeDetailsScreenState extends State<CakeDetailsScreen> {
  double _selectedWeight = 1.0;
  int _quantity = 1;
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final cake = appState.getCakeById(widget.cakeId);

    if (cake == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Cake Details')),
        body: const Center(child: Text('Cake not found')),
      );
    }

    double weightMultiplier = 1.0;
    if (_selectedWeight == 1.0) weightMultiplier = 1.8;
    if (_selectedWeight == 2.0) weightMultiplier = 3.2;
    final totalPrice = cake.price * weightMultiplier * _quantity;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Hero Image Header
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: AppTheme.bgDark,
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.black87,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        cake.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFF132E20),
                          child: const Icon(Icons.cake, size: 80, color: AppTheme.primaryEmerald),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              AppTheme.bgDark.withAlpha(240),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Item Info Section (Matching Reference Mockup)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title and Price Line
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cake.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'by ${cake.bakeryName}',
                                  style: const TextStyle(color: AppTheme.textMutedLight, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '\$${cake.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: AppTheme.primaryEmerald,
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Delivery Estimate, Distance & Rating Row (15-30 min • 1.3 km • ★ 4.8)
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 14, color: AppTheme.primaryEmerald),
                          const SizedBox(width: 4),
                          Text(
                            cake.deliveryTime,
                            style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text('•', style: TextStyle(color: Colors.white38)),
                          ),
                          const Icon(Icons.location_on_outlined, size: 14, color: AppTheme.primaryEmerald),
                          const SizedBox(width: 2),
                          const Text(
                            '1.3 km',
                            style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text('•', style: TextStyle(color: Colors.white38)),
                          ),
                          const Icon(Icons.star, size: 14, color: AppTheme.secondaryAccent),
                          const SizedBox(width: 4),
                          Text(
                            '${cake.rating}',
                            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        'Description',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        cake.description,
                        style: const TextStyle(color: AppTheme.textMutedLight, height: 1.6, fontSize: 14),
                      ),

                      const SizedBox(height: 24),

                      // Weight / Size Selector Cards (Matching Reference Mockup Medium / Large Cards)
                      const Text(
                        'Select Portion Size',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          _buildSizeCard(
                            label: 'Standard',
                            weightStr: '0.5 kg',
                            weightVal: 0.5,
                            isSelected: _selectedWeight == 0.5,
                            onTap: () => setState(() => _selectedWeight = 0.5),
                          ),
                          const SizedBox(width: 14),
                          _buildSizeCard(
                            label: 'Medium',
                            weightStr: '1.0 kg',
                            weightVal: 1.0,
                            isSelected: _selectedWeight == 1.0,
                            onTap: () => setState(() => _selectedWeight = 1.0),
                          ),
                          const SizedBox(width: 14),
                          _buildSizeCard(
                            label: 'Large',
                            weightStr: '2.0 kg',
                            weightVal: 2.0,
                            isSelected: _selectedWeight == 2.0,
                            onTap: () => setState(() => _selectedWeight = 2.0),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        'Custom Message on Cake (Optional)',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF132E20),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF1F4732)),
                        ),
                        child: TextField(
                          controller: _messageController,
                          style: const TextStyle(color: Colors.white),
                          maxLength: 40,
                          decoration: const InputDecoration(
                            hintText: 'e.g. Happy 25th Birthday Sarah! 🎉',
                            hintStyle: TextStyle(color: Colors.white38),
                            border: InputBorder.none,
                            counterText: '',
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        'Quantity',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          IconButton.filledTonal(
                            style: IconButton.styleFrom(backgroundColor: const Color(0xFF132E20)),
                            onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                            icon: const Icon(Icons.remove, color: Colors.white),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              '$_quantity',
                              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          IconButton.filledTonal(
                            style: IconButton.styleFrom(backgroundColor: const Color(0xFF132E20)),
                            onPressed: () => setState(() => _quantity++),
                            icon: const Icon(Icons.add, color: AppTheme.primaryEmerald),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom Action Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0F2D1E),
                boxShadow: const [
                  BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, -5))
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Price', style: TextStyle(fontSize: 12, color: AppTheme.textMutedLight)),
                        Text(
                          '\$${totalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.primaryEmerald,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          for (int i = 0; i < _quantity; i++) {
                            appState.addToCart(
                              cake,
                              weight: _selectedWeight,
                              customMessage: _messageController.text.trim(),
                            );
                          }
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Added ${cake.title} to your cart!'),
                              backgroundColor: AppTheme.primaryEmerald,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
                        label: const Text(
                          'Add to Cart',
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryEmerald,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeCard({
    required String label,
    required String weightStr,
    required double weightVal,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF133E27) : const Color(0xFF132E20),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? AppTheme.primaryEmerald : const Color(0xFF1F4732),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppTheme.primaryEmerald : const Color(0xFF1B402C),
                ),
                child: Icon(
                  Icons.cake_outlined,
                  color: isSelected ? Colors.black : AppTheme.primaryEmerald,
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppTheme.primaryEmerald : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                weightStr,
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
