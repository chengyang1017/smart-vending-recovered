import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ducafe_ui_core/ducafe_ui_core.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../products/models/product.dart';
import '../../cart/providers/cart_provider.dart';

class ProductCard extends ConsumerWidget {
  const ProductCard({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quantity = ref.watch(
      cartProvider.select(
        (cart) => cart[product.id] ?? 0,
      ),
    );

    final notifier = ref.read(cartProvider.notifier);

    final soldOut = product.stock == 0;

    return [
      _buildImage().expanded(),

      Text(product.name)
          .fontSize(22)
          .bold(),

      Text(
        soldOut
            ? 'Sold out'
            : '${product.stock} available',
      )
          .fontSize(14)
          .textColor(
            soldOut ? Colors.red : Colors.grey,
          ),

      Text('RM ${product.price}')
          .fontSize(24)
          .bold()
          .textColor(Colors.green.shade800),

      [
        IconButton.filledTonal(
          onPressed: quantity > 0
              ? () => notifier.remove(product)
              : null,
          icon: const Icon(Icons.remove),
        ),

        Text('$quantity')
            .fontSize(22)
            .bold(),

        IconButton.filled(
          onPressed: quantity < product.stock
              ? () => notifier.add(product)
              : null,
          icon: const Icon(Icons.add),
        ),
      ].toRow(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
      ),
    ].toColumn(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      separator: const SizedBox(height: 8),
    ).padding(all: 16).card();
  }

  Widget _buildImage() {
    final imageUrl = product.imageUrl;

    if (imageUrl == null || imageUrl.isEmpty) {
      return const Icon(
        Icons.local_drink_outlined,
        size: 80,
        color: Colors.grey,
      ).center();
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.contain,
      placeholder: (_, _) =>
          const CircularProgressIndicator().center(),
      errorWidget: (_, _, _) =>
          const Icon(Icons.broken_image_outlined).center(),
    );
  }
}