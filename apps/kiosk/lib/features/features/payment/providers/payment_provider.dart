import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../orders/models/order.dart';
import '../../orders/providers/order_provider.dart';

class PaymentNotifier extends AsyncNotifier<Order?> {
  @override
  Order? build() => null;

  Future<void> pay({
    required int orderId,
  }) async {
    if (state.isLoading) return;

    final repository = ref.read(
      orderRepositoryProvider,
    );

    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return repository.simulatePayment(
        orderId: orderId,
      );
    });
  }

  void reset() {
    if (state.isLoading) return;

    state = const AsyncData(null);
  }
}

final paymentProvider =
    AsyncNotifierProvider<PaymentNotifier, Order?>(
  PaymentNotifier.new,
);