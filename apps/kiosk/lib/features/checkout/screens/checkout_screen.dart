import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ducafe_ui_core/ducafe_ui_core.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

import '../../payment/providers/payment_provider.dart';
import '../../orders/providers/order_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../cart/providers/cart_summary_provider.dart';
import '../../products/providers/products_provider.dart';

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  static const machineCode = 'VM-001';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);

    final products = ref.watch(
      productsProvider(machineCode),
    );

    final total = ref.watch(
      cartTotalProvider(machineCode),
    );

    final orderState = ref.watch(orderProvider);

    final isSubmitting = orderState.isLoading;
    final isOrderCreated = orderState.value != null;

    ref.listen(orderProvider, (previous, next) {
      if (next.isLoading) return;

      next.when(
        loading: () {},

        error: (error, stackTrace) {
          final data = error is DioException
              ? error.response?.data
              : null;

          final message = data is Map
              ? data['message']?.toString()
              : null;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                message ?? 'Unable to create order',
              ),
            ),
          );
        },

        data: (order) {
          if (order == null) return;

          ref.read(paymentProvider.notifier).reset();

          context.push('/payment');
        },
      );
    });

    return PopScope(
      canPop: !isSubmitting && !isOrderCreated,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading:
              !isSubmitting && !isOrderCreated,
          title: const Text('Checkout')
              .fontSize(26)
              .bold(),
        ),

        body: products.when(
          loading: () =>
              const CircularProgressIndicator().center(),

          error: (error, stackTrace) => <Widget>[
            const Icon(
              Icons.error_outline,
              size: 48,
            ),

            const Text('Unable to load order')
                .fontSize(20)
                .bold(),

            FilledButton(
              onPressed: () {
                ref.invalidate(
                  productsProvider(machineCode),
                );
              },
              child: const Text('Retry'),
            ),
          ].toColumn(
            mainAxisSize: MainAxisSize.min,
            separator: const SizedBox(height: 16),
          ).center(),

          data: (items) {
            final selected = items.where(
              (product) => (cart[product.id] ?? 0) > 0,
            ).toList();

            if (selected.isEmpty && !isOrderCreated) {
              return const Text('Your cart is empty')
                  .fontSize(20)
                  .center();
            }

            return <Widget>[
              const Text('Order Summary')
                  .fontSize(28)
                  .bold()
                  .padding(all: 16),

              ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: selected.length,
                itemBuilder: (context, index) {
                  final product = selected[index];

                  final quantity = cart[product.id] ?? 0;

                  final priceInSen = (
                    double.parse(product.price) * 100
                  ).round();

                  final subtotal = priceInSen * quantity;

                  return ListTile(
                    leading: const Icon(
                      Icons.local_drink_outlined,
                      size: 40,
                    ),

                    title: Text(product.name)
                        .fontSize(20)
                        .bold(),

                    subtitle: Text(
                      'RM ${product.price} × $quantity',
                    ),

                    trailing: Text(
                      'RM ${(subtotal / 100).toStringAsFixed(2)}',
                    ).fontSize(20).bold(),
                  ).card();
                },
              ).expanded(),

              const Divider(),

              <Widget>[
                const Text('Total')
                    .fontSize(22)
                    .expanded(),

                Text(
                  'RM ${orderState.value?.totalAmount ?? (total / 100).toStringAsFixed(2)}',
                ).fontSize(32).bold(),
              ].toRow().padding(all: 20),

              FilledButton(
                onPressed: isSubmitting
                    ? null
                    : isOrderCreated
                        ? () => context.push('/payment')
                        : total <= 0
                            ? null
                            : () {
                                ref
                                    .read(orderProvider.notifier)
                                    .createOrder(
                                      machineCode: machineCode,
                                      cart: cart,
                                    );
                              },

                child: isSubmitting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ).padding(all: 8)
                    : Text(
                        isOrderCreated
                            ? 'Continue to Payment'
                            : 'Proceed to Payment',
                      ).fontSize(20).padding(all: 12),
              ).padding(all: 16),
            ].toColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
            ).safeArea();
          },
        ),
      ),
    );
  }
}