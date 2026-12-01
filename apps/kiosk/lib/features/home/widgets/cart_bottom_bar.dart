import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ducafe_ui_core/ducafe_ui_core.dart';

import '../../cart/providers/cart_provider.dart';
import '../../cart/providers/cart_summary_provider.dart';

class CartBottomBar extends ConsumerWidget {
  const CartBottomBar({
    super.key,
    required this.machineCode,
    required this.onCheckout,
  });

  final String machineCode;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider);
    final total = ref.watch(cartTotalProvider(machineCode));
    final cart = ref.read(cartProvider.notifier);
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.primaryContainer,
      child: <Widget>[
        const Icon(
          Icons.shopping_cart_outlined,
          size: 36,
        ),

        <Widget>[
          Text('$count items').fontSize(16),

          Text('RM ${(total / 100).toStringAsFixed(2)}')
              .fontSize(28)
              .bold(),
        ].toColumn(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
        ).expanded(),

        OutlinedButton(
          onPressed: count == 0 ? null : cart.clear,
          child: const Text('Clear').fontSize(18),
        ),

        FilledButton(
          onPressed: count == 0 ? null : onCheckout,
          child: const Text('Checkout').fontSize(18),
        ),
      ].toRow(
        crossAxisAlignment: CrossAxisAlignment.center,
        separator: const SizedBox(width: 16),
      ).padding(all: 20).safeArea(),
    );
  }
}