class Cake {
  final String id;
  final String title;
  final String bakeryName;
  final double price;
  final double rating;
  final int reviewsCount;
  final String imageUrl;
  final String description;
  final String category;
  final List<double> weightOptions;
  final bool isBestseller;
  final String deliveryTime;
  final List<String> tags;

  const Cake({
    required this.id,
    required this.title,
    required this.bakeryName,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.imageUrl,
    required this.description,
    required this.category,
    required this.weightOptions,
    this.isBestseller = false,
    required this.deliveryTime,
    this.tags = const [],
  });

  factory Cake.fromJson(Map<String, dynamic> json) {
    return Cake(
      id: json['id'] as String,
      title: json['title'] as String,
      bakeryName: json['bakery_name'] as String? ?? 'Artisanal Home Baker',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num? ?? 4.8).toDouble(),
      reviewsCount: json['reviews_count'] as int? ?? 42,
      imageUrl: json['image_url'] as String,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'Birthday',
      weightOptions: (json['weight_options'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          [0.5, 1.0, 2.0],
      isBestseller: json['is_bestseller'] as bool? ?? false,
      deliveryTime: json['delivery_time'] as String? ?? '30-45 mins',
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'bakery_name': bakeryName,
      'price': price,
      'rating': rating,
      'reviews_count': reviewsCount,
      'image_url': imageUrl,
      'description': description,
      'category': category,
      'weight_options': weightOptions,
      'is_bestseller': isBestseller,
      'delivery_time': deliveryTime,
      'tags': tags,
    };
  }
}
