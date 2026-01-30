class Product {
  final int id;
  final String title;
  final int price;
  final int stock;
  final String thumbnail;
  final String brand;
  final String category;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.stock,
    required this.thumbnail,
    required this.brand,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    num originalPrice = json['price'] ?? 0;
    int idrPrice = (originalPrice * 15000).toInt();

    return Product(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      price: idrPrice,
      stock: json['stock'] ?? 0,
      thumbnail: json['thumbnail'] ?? '',
      brand: json['brand'] ?? 'Generic',
      category: json['category'] ?? 'General',
    );
  }
}