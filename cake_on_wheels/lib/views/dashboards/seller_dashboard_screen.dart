import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_state_provider.dart';
import '../widgets/add_cake_modal.dart';

class SellerDashboardScreen extends StatelessWidget {
  const SellerDashboardScreen({super.key});

  void _openAddCakeModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddCakeModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final sellerCakes = appState.cakes.where((c) => c.bakeryName == 'Sweet Artisan Bakery' || c.bakeryName == 'Sweet Artisan Studio').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Baker / Seller Portal', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bakery Banner Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryGold.withAlpha(50),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.storefront, color: AppTheme.secondaryGold, size: 28),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Sweet Artisan Bakery', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        Text('Status: Verified Home Baker • FSSAI Approved', style: TextStyle(fontSize: 12, color: Colors.green)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: _buildMetricTile(context, label: 'Today Revenue', value: '\$348.50', icon: Icons.attach_money)),
                const SizedBox(width: 12),
                Expanded(child: _buildMetricTile(context, label: 'Listed Cakes', value: '${sellerCakes.length}', icon: Icons.cake_outlined)),
              ],
            ),

            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Bakery Inventory', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
                ElevatedButton.icon(
                  onPressed: () => _openAddCakeModal(context),
                  icon: const Icon(Icons.add, size: 18, color: Colors.white),
                  label: const Text('Add Cake', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBerry,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: sellerCakes.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(
                        child: Text('No cakes listed yet. Tap "Add Cake" above to publish your first listing!'),
                      ),
                    )
                  : Column(
                      children: sellerCakes.map((cake) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isDark ? AppTheme.bgDark.withAlpha(120) : Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                              child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  cake.imageUrl,
                                  width: 44,
                                  height: 44,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.cake, color: AppTheme.primaryBerry),
                                ),
                              ),
                              title: Text(cake.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              subtitle: Text('${cake.category} • \$${cake.price.toStringAsFixed(2)} • ${cake.deliveryTime}'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                                    onPressed: () {
                                      appState.removeCake(cake.id);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('"${cake.title}" removed from inventory'),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                    tooltip: 'Remove Listing',
                                  ),
                                ],
                              ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(BuildContext context, {required String label, required String value, required IconData icon}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.secondaryGold),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
