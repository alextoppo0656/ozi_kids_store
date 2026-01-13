class Product {
  final String id;
  final String name;
  final double price;
  final double originalPrice;
  final String discount;
  final String image;
  final String category;
  final String ageRange;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.image,
    required this.category,
    required this.ageRange,
  });

  double get savings => originalPrice - price;
  
  String get discountPercent {
    final percent = ((originalPrice - price) / originalPrice * 100).round();
    return '$percent% off';
  }
}