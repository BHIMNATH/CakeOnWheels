import 'cart_item_model.dart';

class Order {
  final String orderId;
  final DateTime orderDate;
  final List<CartItem> items;
  final double totalAmount;
  final String status; // 'Preparing', 'Out for Delivery', 'Delivered'
  final String deliveryAddress;
  final String paymentMethod;

  const Order({
    required this.orderId,
    required this.orderDate,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.deliveryAddress,
    required this.paymentMethod,
  });
}
