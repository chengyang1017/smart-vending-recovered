import 'package:dio/dio.dart';

import '../models/product.dart';

class ProductService {
  const ProductService(this._dio);

  final Dio _dio;

  Future<List<Product>> getProducts(
    String machineCode,
  ) async {
    final response = await _dio.get<List<dynamic>>(
      'machines/$machineCode/products',
    );

    final data = response.data!;

    return data
        .map(
          (json) => Product.fromJson(
            json as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}