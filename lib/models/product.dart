class Product {
  final String id;
  final String name;
  double price;
  final String image;
  final double rating;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    this.description = '',
  });
}