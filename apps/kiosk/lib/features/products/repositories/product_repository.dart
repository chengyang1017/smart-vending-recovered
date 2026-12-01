import '../models/product.dart';
import '../services/product_service.dart';

class ProductRepository {
  const ProductRepository(this._service);

  final ProductService _service;

  Future<List<Product>> getProducts(
    String machineCode,
  ) {
    return _service.getProducts(machineCode);
  }
}