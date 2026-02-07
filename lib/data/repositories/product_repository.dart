import '../models/product_model.dart';

class ProductRepository {
  static List<Product> products = [
    Product(
      id: '1',
      name: 'iPhone 14',
      barcode: '8901234567890',
      price: 120000,
      image: 'iphone.png',
    ),
    Product(
      id: '2',
      name: 'Samsung Galaxy S23',
      barcode: '8909876543210',
      price: 98000,
      image: 'samsung.png',
    ),
  ];

  static Product? getProductByBarcode(String barcode) {
    try {
      return products.firstWhere(
        (product) => product.barcode == barcode,
      );
    } catch (e) {
      return null;
    }
  }
}
