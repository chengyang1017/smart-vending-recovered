import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../products/providers/products_provider.dart';
import 'cart_provider.dart';

final cartCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);

  return cart.values.fold(
    0,
    (total, quantity) => total + quantity,
  );
});

final cartTotalProvider = Provider.family<int, String>(
  (ref, machineCode) {
    final cart = ref.watch(cartProvider);

    final products = ref.watch(
      productsProvider(machineCode),
    ).value;

    if (products == null) return 0;

    return products.fold<int>(0, (total, product) {
      final quantity = cart[product.id] ?? 0;

      final priceInSen = (
        double.parse(product.price) * 100
      ).round();

      return total + priceInSen * quantity;
    });
  },
);