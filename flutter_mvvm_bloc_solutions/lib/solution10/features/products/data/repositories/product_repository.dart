import '../models/product.dart';

class ProductRepository {
  Future<List<Product>> getProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return const [
      Product(id: '1', name: 'Headphones', price: 299.99),
      Product(id: '2', name: 'Smart Watch', price: 199.99),
      Product(id: '3', name: 'Laptop Stand', price: 49.99),
    ];
  }
}
