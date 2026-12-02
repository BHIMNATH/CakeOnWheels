import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/theme/app_theme.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController _addressController = TextEditingController(
    text: '742 Evergreen Terrace, Apt 4B, Springfield',
  );
  String _selectedPaymentMethod = 'Cash on Delivery';

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Delivery Address Header
            Text('Delivery Address', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: TextField(
                controller: _addressController,
                maxLines: 2,
                decoration: const InputDecoration(
                  icon: Icon(Icons.location_on_outlined, color: AppTheme.primaryBerry),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 24),
            Text('Payment Method', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 10),
            ...['Cash on Delivery', 'UPI / Instant Pay', 'Credit / Debit Card'].map((method) {
              final isSelected = _selectedPaymentMethod == method;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryBerry : (isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  child: ListTile(
                  leading: Icon(
                    method.contains('Cash')
                        ? Icons.payments_outlined
                        : (method.contains('UPI') ? Icons.qr_code_2 : Icons.credit_card),
                    color: AppTheme.primaryBerry,
                  ),
                  title: Text(method, style: const TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Radio<String>(
                    value: method,
                    groupValue: _selectedPaymentMethod,
                    activeColor: AppTheme.primaryBerry,
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedPaymentMethod = val);
                    },
                  ),
                  onTap: () => setState(() => _selectedPaymentMethod = method),
                ),
              ),
            );
            }),

            const SizedBox(height: 24),
            Text('Order Summary', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppTheme.bgCardDark : AppTheme.bgCardLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? AppTheme.bgCardBorderDark : AppTheme.bgCardBorderLight),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Items'),
                      Text('${appState.cartCount} items'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Payable'),
                      Text(
                        '\$${appState.totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBerry,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final order = appState.placeOrder(
                    address: _addressController.text.trim(),
                    paymentMethod: _selectedPaymentMethod,
                  );

                  if (order != null) {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (ctx) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        title: const Column(
                          children: [
                            Icon(Icons.check_circle_outline, color: Colors.green, size: 60),
                            SizedBox(height: 12),
                            Text('Order Confirmed!', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Order ID: ${order.orderId}', style: const TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            const Text('Your artisanal baker is currently preparing your order! Delivery expected in 30 mins.'),
                          ],
                        ),
                        actions: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(ctx);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryBerry),
                            child: const Text('Back to Home', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBerry,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text(
                  'Place Order Now',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
