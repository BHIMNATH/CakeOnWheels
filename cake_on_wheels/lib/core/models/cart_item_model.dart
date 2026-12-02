import 'cake_model.dart';

class CartItem {
  final String id;
  final Cake cake;
  final double selectedWeight; // in kg
  final String customMessage;
  int quantity;

  CartItem({
    required this.id,
    required this.cake,
    required this.selectedWeight,
    this.customMessage = '',
    this.quantity = 1,
  });

  double get totalPrice {
    // Weight multiplier: 0.5kg = 1.0x base, 1.0kg = 1.8x base, 2.0kg = 3.2x base
    double weightMultiplier = 1.0;
    if (selectedWeight == 1.0) weightMultiplier = 1.8;
    if (selectedWeight == 2.0) weightMultiplier = 3.2;

    return cake.price * weightMultiplier * quantity;
  }
}
