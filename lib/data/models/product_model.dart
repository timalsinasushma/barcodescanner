class Product {
  final String id;
  final String name;
  final String barcode;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.barcode,
    required this.price,
    required this.image,
  });

  // Convert JSON → Object
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      barcode: json['barcode'],
      price: json['price'].toDouble(),
      image: json['image'],
    );
  }

  // Convert Object → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'barcode': barcode,
      'price': price,
      'image': image,
    };
  }
}
