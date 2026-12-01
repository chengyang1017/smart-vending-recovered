import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/network/dio_provider.dart';
import '../models/order.dart';
import '../services/order_service.dart';
import '../repositories/order_repository.dart';

final orderServiceProvider = Provider<OrderService>((ref) {
  return OrderService(ref.watch(dioProvider));
});

final orderRepositoryProvider =
    Provider<OrderRepository>((ref) {
  return OrderRepository(
    ref.watch(orderServiceProvider),
  );
});

class OrderNotifier extends AsyncNotifier<Order?> {
  @override
  Order? build() => null;

  Future<void> createOrder({
    required String machineCode,
    required Map<int, int> cart,
  }) async {
    if (state.isLoading || cart.isEmpty) return;

    final repository = ref.read(
      orderRepositoryProvider,
    );

    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return repository.createOrder(
        machineCode: machineCode,
        cart: cart,
      );
    });
  }

  void reset() {
    if (state.isLoading) return;

    state = const AsyncData(null);
  }
}

final orderProvider =
    AsyncNotifierProvider<OrderNotifier, Order?>(
  OrderNotifier.new,
);