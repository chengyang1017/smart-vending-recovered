import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/network/dio_provider.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../repositories/product_repository.dart';

final productServiceProvider = Provider<ProductService>(
  (ref) {
    final dio = ref.watch(dioProvider);

    return ProductService(dio);
  },
);

final productRepositoryProvider =
    Provider<ProductRepository>((ref) {
  final service = ref.watch(productServiceProvider);

  return ProductRepository(service);
});

final productsProvider =
    FutureProvider.family<List<Product>, String>(
  (ref, machineCode) {
    final repository = ref.watch(
      productRepositoryProvider,
    );

    return repository.getProducts(machineCode);
  },
);