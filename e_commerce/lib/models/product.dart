class Product {
  final int id;
  final String name;
  final String category;
  final String image;
  final double price;
  final String description;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.description,
    this.quantity = 1,
  });
}
