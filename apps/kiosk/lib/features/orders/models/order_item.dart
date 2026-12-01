import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_item.freezed.dart';
part 'order_item.g.dart';

@freezed
abstract class OrderItem with _$OrderItem {
  const factory OrderItem({
    required int id,

    @JsonKey(name: 'order_id')
    required int orderId,

    @JsonKey(name: 'product_id')
    required int productId,

    @JsonKey(name: 'product_name')
    required String productName,

    required int quantity,

    @JsonKey(name: 'unit_price')
    required String unitPrice,

    required String subtotal,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);
}