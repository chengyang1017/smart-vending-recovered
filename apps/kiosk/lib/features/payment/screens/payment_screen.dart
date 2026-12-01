import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ducafe_ui_core/ducafe_ui_core.dart';
import 'package:go_router/go_router.dart';

import '../../cart/providers/cart_provider.dart';
import '../../orders/providers/order_provider.dart';
import '../providers/payment_provider.dart';

class PaymentScreen extends ConsumerWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(orderProvider).value;
    final paymentState = ref.watch(paymentProvider);
    final paidOrder = paymentState.value;

    final isPaying = paymentState.isLoading;

    final isPaid = paidOrder?.id == order?.id &&
        paidOrder?.paymentStatus == 'paid';

    final colors = Theme.of(context).colorScheme;

    ref.listen(paymentProvider, (previous, next) {
      if (next.isLoading) return;

      next.when(
        loading: () {},
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Payment failed. Please try again.',
              ),
            ),
          );
        },
        data: (result) {
          if (result?.paymentStatus != 'paid' ||
              result?.id != order?.id) {
            return;
          }

          ref.read(cartProvider.notifier).clear();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Payment successful'),
            ),
          );
        },
      );
    });

    if (order == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Payment'),
        ),
        body: <Widget>[
          const Text('No active order').fontSize(22),

          FilledButton(
            onPressed: () => context.go('/'),
            child: const Text('Return to Home'),
          ),
        ].toColumn(
          mainAxisSize: MainAxisSize.min,
          separator: const SizedBox(height: 16),
        ).center(),
      );
    }

    return PopScope(
      canPop: !isPaying && !isPaid,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !isPaying && !isPaid,
          title: const Text('Payment')
              .fontSize(26)
              .bold(),
        ),

        body: <Widget>[
          const SizedBox(height: 32),

          Icon(
            isPaid
                ? Icons.check_circle_outline
                : Icons.account_balance_wallet_outlined,
            size: 90,
            color: colors.primary,
          ).center(),

          Text(
            isPaid ? 'Payment Successful' : 'Amount to Pay',
          ).fontSize(22).center(),

          Text('RM ${order.totalAmount}')
              .fontSize(48)
              .bold()
              .textColor(colors.primary)
              .center(),

          Text('Order #${order.id}')
              .fontSize(16)
              .center(),

          const SizedBox(height: 24),

          ListTile(
            leading: const Icon(
              Icons.credit_card,
              size: 36,
            ),
            title: const Text('Simulated Payment')
                .fontSize(20)
                .bold(),
            subtitle: const Text('Development mode'),
            trailing: Icon(
              isPaid
                  ? Icons.check_circle
                  : Icons.radio_button_checked,
              color: colors.primary,
            ),
          ).card(),

          const Spacer(),

          if (isPaid)
            FilledButton(
              onPressed: () {
                ref.read(orderProvider.notifier).reset();
                ref.read(paymentProvider.notifier).reset();

                context.go('/');
              },
              child: const Text('Return to Home')
                  .fontSize(20)
                  .padding(all: 12),
            )
          else
            FilledButton(
              onPressed: isPaying
                  ? null
                  : () {
                      ref.read(paymentProvider.notifier).pay(
                        orderId: order.id,
                      );
                    },
              child: isPaying
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ).padding(all: 8)
                  : Text('Pay RM ${order.totalAmount}')
                      .fontSize(20)
                      .padding(all: 12),
            ),
        ].toColumn(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          separator: const SizedBox(height: 16),
        ).padding(all: 24).safeArea(),
      ),
    );
  }
}