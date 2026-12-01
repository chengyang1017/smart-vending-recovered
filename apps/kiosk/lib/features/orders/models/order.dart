import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_item.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@freezed
abstract class Order with _$Order {
  const factory Order({
    required int id,

    @JsonKey(name: 'machine_id')
    required int machineId,

    @JsonKey(name: 'order_number')
    required String orderNumber,

    @JsonKey(name: 'total_amount')
    required String totalAmount,

    required String status,

    @JsonKey(name: 'payment_status')
    required String paymentStatus,

    required List<OrderItem> items,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) =>
      _$OrderFromJson(json);
}