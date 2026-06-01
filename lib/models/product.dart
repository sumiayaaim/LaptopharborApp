class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String imageUrl;
  final double price;
  final double rating;
  final String description;
  final Map<String, String> specs;
  final List<String> reviews;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.description,
    required this.specs,
    required this.reviews,
  });
}
