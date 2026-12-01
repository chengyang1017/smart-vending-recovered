import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../products/models/product.dart';

class CartNotifier extends Notifier<Map<int, int>> {
  @override
  Map<int, int> build() {
    return {};
  }

  void add(Product product) {
    final quantity = state[product.id] ?? 0;

    if (quantity >= product.stock) return;

    state = {
      ...state,
      product.id: quantity + 1,
    };
  }

  void remove(Product product) {
    final quantity = state[product.id] ?? 0;

    if (quantity == 0) return;

    final updated = {...state};

    if (quantity == 1) {
      updated.remove(product.id);
    } else {
      updated[product.id] = quantity - 1;
    }

    state = updated;
  }

  void clear() {
    state = {};
  }
}

final cartProvider =
    NotifierProvider<CartNotifier, Map<int, int>>(
  CartNotifier.new,
);