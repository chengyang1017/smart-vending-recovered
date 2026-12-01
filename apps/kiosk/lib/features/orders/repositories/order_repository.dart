import '../models/order.dart';
import '../services/order_service.dart';

class OrderRepository {
  const OrderRepository(this._service);

  final OrderService _service;

  Future<Order> createOrder({
    required String machineCode,
    required Map<int, int> cart,
  }) {
    return _service.createOrder(
      machineCode: machineCode,
      cart: cart,
    );
  }

  Future<Order> simulatePayment({
    required int orderId,
  }) {
    return _service.simulatePayment(
      orderId: orderId,
    );
  }
}