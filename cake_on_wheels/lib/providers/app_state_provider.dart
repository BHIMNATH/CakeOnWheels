import 'package:flutter/material.dart';
import '../core/models/cake_model.dart';
import '../core/models/cart_item_model.dart';
import '../core/models/order_model.dart';

class AppStateProvider extends ChangeNotifier {
  // Theme State
  bool _isDarkMode = true;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // Active User Role: 'guest', 'buyer', 'seller', 'partner', 'admin'
  String _userRole = 'buyer';
  String get userRole => _userRole;
  String _userName = 'Alex Morgan';
  String get userName => _userName;

  void setUserRole(String role, {String name = 'Alex Morgan'}) {
    _userRole = role;
    _userName = name;
    notifyListeners();
  }

  // Search & Category Filter State
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  String _selectedCategory = 'All';
  String get selectedCategory => _selectedCategory;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Dynamic Cake Inventory Catalog
  final List<Cake> _cakes = [
    const Cake(
      id: 'c1',
      title: 'Velvet Raspberry Truffle',
      bakeryName: 'The Berry Oven',
      price: 24.99,
      rating: 4.9,
      reviewsCount: 128,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80',
      description: 'Rich dark chocolate sponge layers infused with pure raspberry reduction and topped with hand-crafted dark chocolate truffles.',
      category: 'Birthday',
      weightOptions: [0.5, 1.0, 2.0],
      isBestseller: true,
      deliveryTime: '25-35 mins',
      tags: ['Chocolate', 'Berry', 'Bestseller'],
    ),
    const Cake(
      id: 'c2',
      title: 'Caramel Macadamia Crunch',
      bakeryName: 'Sweet Artisan Bakery',
      price: 28.50,
      rating: 4.8,
      reviewsCount: 94,
      imageUrl: 'https://images.unsplash.com/photo-1535141192574-5d4897c13136?auto=format&fit=crop&w=800&q=80',
      description: 'Decadent salted caramel buttercream layered between fluffy vanilla sponge and toasted macadamia nuts.',
      category: 'Wedding',
      weightOptions: [1.0, 2.0],
      isBestseller: true,
      deliveryTime: '35-45 mins',
      tags: ['Caramel', 'Nuts', 'Premium'],
    ),
    const Cake(
      id: 'c3',
      title: 'Matcha Pistachio Delight',
      bakeryName: 'Zen Pastry House',
      price: 22.00,
      rating: 4.7,
      reviewsCount: 63,
      imageUrl: 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=80',
      description: 'Uji matcha green tea whip infused with white chocolate ganache and roasted crushed pistachios.',
      category: 'Vegan',
      weightOptions: [0.5, 1.0],
      isBestseller: false,
      deliveryTime: '30-40 mins',
      tags: ['Matcha', 'Vegan', 'Organic'],
    ),
    const Cake(
      id: 'c4',
      title: 'Golden Honeycomb Cupcake Set',
      bakeryName: 'Sweet Artisan Bakery',
      price: 18.00,
      rating: 4.9,
      reviewsCount: 210,
      imageUrl: 'https://images.unsplash.com/photo-1587314168485-3236d6710814?auto=format&fit=crop&w=800&q=80',
      description: 'Box of 6 signature honey buttercream cupcakes topped with edible gold leaf and real honeycomb shards.',
      category: 'Cupcakes',
      weightOptions: [0.5],
      isBestseller: true,
      deliveryTime: '20-30 mins',
      tags: ['Cupcakes', 'Honey', 'Gift Box'],
    ),
    const Cake(
      id: 'c5',
      title: 'Strawberry Champagne Rosé',
      bakeryName: 'Maison du Gâteau',
      price: 32.00,
      rating: 4.95,
      reviewsCount: 88,
      imageUrl: 'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?auto=format&fit=crop&w=800&q=80',
      description: 'Fresh wild strawberries soaked in organic Rosé champagne with delicate Swiss meringue icing.',
      category: 'Custom',
      weightOptions: [1.0, 2.0],
      isBestseller: false,
      deliveryTime: '40-50 mins',
      tags: ['Champagne', 'Strawberry', 'Celebration'],
    ),
  ];

  List<Cake> get cakes => List.unmodifiable(_cakes);

  List<Cake> get filteredCakes {
    return _cakes.where((cake) {
      final matchesCategory = _selectedCategory == 'All' || cake.category == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          cake.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          cake.bakeryName.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Cake? getCakeById(String id) {
    try {
      return _cakes.firstWhere((c) => c.id == id);
    } catch (_) {
      return _cakes.first;
    }
  }

  void addCake(Cake cake) {
    _cakes.insert(0, cake);
    notifyListeners();
  }

  void removeCake(String cakeId) {
    _cakes.removeWhere((c) => c.id == cakeId);
    notifyListeners();
  }

  // Admin Options & Platform Management State
  final List<Map<String, String>> _verificationRequests = [
    {
      'id': 'v1',
      'name': 'Cinnamon & Sugar Studio',
      'details': 'FSSAI ID: 21523094002931 • Registered Bakery',
      'status': 'Pending Review',
    },
    {
      'id': 'v2',
      'name': 'Gluten-Free Delights Co.',
      'details': 'FSSAI ID: 10020011004812 • Organic Certified',
      'status': 'Pending Review',
    },
    {
      'id': 'v3',
      'name': 'Sweet Artisan Bakery',
      'details': 'FSSAI ID: 39019284019284 • Home Baker',
      'status': 'Approved',
    },
  ];

  List<Map<String, String>> get verificationRequests => List.unmodifiable(_verificationRequests);

  final List<Map<String, String>> _driverOnboardingRequests = [
    {
      'id': 'd1',
      'name': 'Marcus Vance',
      'details': 'Vehicle: Electric Scooter • DL Verified',
      'status': 'Pending Review',
    },
    {
      'id': 'd2',
      'name': 'Elena Rostova',
      'details': 'Vehicle: E-Bike • ID Verified',
      'status': 'Pending Review',
    },
  ];

  List<Map<String, String>> get driverOnboardingRequests => List.unmodifiable(_driverOnboardingRequests);

  bool _surgePricingEnabled = false;
  bool get surgePricingEnabled => _surgePricingEnabled;

  bool _freeDeliveryPromo = false;
  bool get freeDeliveryPromo => _freeDeliveryPromo;

  bool _maintenanceMode = false;
  bool get maintenanceMode => _maintenanceMode;

  double _platformCommissionRate = 12.5;
  double get platformCommissionRate => _platformCommissionRate;

  void updateVerificationStatus(String id, String newStatus) {
    final index = _verificationRequests.indexWhere((r) => r['id'] == id);
    if (index >= 0) {
      _verificationRequests[index]['status'] = newStatus;
      notifyListeners();
    }
  }

  void updateDriverStatus(String id, String newStatus) {
    final index = _driverOnboardingRequests.indexWhere((r) => r['id'] == id);
    if (index >= 0) {
      _driverOnboardingRequests[index]['status'] = newStatus;
      notifyListeners();
    }
  }

  void toggleSurgePricing() {
    _surgePricingEnabled = !_surgePricingEnabled;
    notifyListeners();
  }

  void toggleFreeDeliveryPromo() {
    _freeDeliveryPromo = !_freeDeliveryPromo;
    notifyListeners();
  }

  void toggleMaintenanceMode() {
    _maintenanceMode = !_maintenanceMode;
    notifyListeners();
  }

  void setCommissionRate(double rate) {
    _platformCommissionRate = rate;
    notifyListeners();
  }

  // Cart State Management
  final List<CartItem> _cartItems = [];
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  int get cartCount {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  double _discountPercentage = 0.0;
  String? _appliedCouponCode;
  String? get appliedCouponCode => _appliedCouponCode;

  double get deliveryFee => _cartItems.isEmpty ? 0.0 : (_appliedCouponCode == 'FREEDEL' ? 0.0 : 4.99);

  double get discountAmount => subtotal * _discountPercentage;

  double get totalAmount {
    if (_cartItems.isEmpty) return 0.0;
    final calc = subtotal - discountAmount + deliveryFee;
    return calc < 0 ? 0.0 : calc;
  }

  void addToCart(Cake cake, {double weight = 0.5, String customMessage = ''}) {
    final existingIndex = _cartItems.indexWhere(
      (item) => item.cake.id == cake.id && item.selectedWeight == weight && item.customMessage == customMessage,
    );

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += 1;
    } else {
      _cartItems.add(CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        cake: cake,
        selectedWeight: weight,
        customMessage: customMessage,
        quantity: 1,
      ));
    }
    notifyListeners();
  }

  void updateQuantity(String cartItemId, int delta) {
    final index = _cartItems.indexWhere((item) => item.id == cartItemId);
    if (index >= 0) {
      _cartItems[index].quantity += delta;
      if (_cartItems[index].quantity <= 0) {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeFromCart(String cartItemId) {
    _cartItems.removeWhere((item) => item.id == cartItemId);
    notifyListeners();
  }

  bool applyCoupon(String code) {
    final cleanCode = code.trim().toUpperCase();
    if (cleanCode == 'CAKE20') {
      _discountPercentage = 0.20;
      _appliedCouponCode = 'CAKE20 (20% OFF)';
      notifyListeners();
      return true;
    } else if (cleanCode == 'FREEDEL') {
      _discountPercentage = 0.0;
      _appliedCouponCode = 'FREEDEL';
      notifyListeners();
      return true;
    }
    return false;
  }

  void removeCoupon() {
    _discountPercentage = 0.0;
    _appliedCouponCode = null;
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    _appliedCouponCode = null;
    _discountPercentage = 0.0;
    notifyListeners();
  }

  // Order Placement State
  final List<Order> _orders = [];
  List<Order> get orders => List.unmodifiable(_orders);

  Order? placeOrder({required String address, required String paymentMethod}) {
    if (_cartItems.isEmpty) return null;

    final newOrder = Order(
      orderId: 'CW-${(100000 + DateTime.now().millisecond * 100)}',
      orderDate: DateTime.now(),
      items: List.from(_cartItems),
      totalAmount: totalAmount,
      status: 'Preparing',
      deliveryAddress: address,
      paymentMethod: paymentMethod,
    );

    _orders.insert(0, newOrder);
    clearCart();
    notifyListeners();
    return newOrder;
  }
}
