import 'package:dio/dio.dart';

import '../models/order.dart';

class OrderService {
  const OrderService(this._dio);

  final Dio _dio;

  Future<Order> createOrder({
    required String machineCode,
    required Map<int, int> cart,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'orders',
      data: {
        'machine_code': machineCode,
        'items': cart.entries.map((entry) {
          return {
            'product_id': entry.key,
            'quantity': entry.value,
          };
        }).toList(),
      },
    );

    return Order.fromJson(response.data!);
  }

  Future<Order> simulatePayment({
    required int orderId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'orders/$orderId/simulate-payment',
    );

    return Order.fromJson(response.data!);
  }
}