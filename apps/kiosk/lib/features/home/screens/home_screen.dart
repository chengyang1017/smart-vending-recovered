import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ducafe_ui_core/ducafe_ui_core.dart';
import 'package:go_router/go_router.dart';

import '../../products/models/category.dart';
import '../../products/providers/products_provider.dart';
import '../../machine/providers/machine_status_provider.dart';

import '../providers/selected_category_provider.dart';
import '../widgets/category_selector.dart';
import '../widgets/product_grid.dart';
import '../widgets/cart_bottom_bar.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const machineCode = 'VM-001';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(
      productsProvider(machineCode),
    );

    final selectedCategory = ref.watch(
      selectedCategoryProvider,
    );

    final machineStatus = ref.watch(
      machineStatusProvider(machineCode),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Vending')
            .fontSize(26)
            .bold(),

        actions: [
          machineStatus.when(
            loading: () => const Text(
              'Waiting for status...',
            ).fontSize(14),

            error: (error, stackTrace) => const Text(
              'MQTT Disconnected',
            ).textColor(Colors.red),

            data: (status) => <Widget>[
              Icon(
                Icons.circle,
                size: 12,
                color: switch (status) {
                  'online' => Colors.green,
                  'maintenance' => Colors.orange,
                  _ => Colors.red,
                },
              ),

              Text(status.toUpperCase())
                  .fontSize(14)
                  .bold(),
            ].toRow(
              mainAxisSize: MainAxisSize.min,
              separator: const SizedBox(width: 8),
            ),
          ).padding(all: 12).center(),

          IconButton(
            onPressed: () {
              ref.invalidate(
                productsProvider(machineCode),
              );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      bottomNavigationBar: CartBottomBar(
        machineCode: machineCode,
        onCheckout: () {
          context.push('/checkout');
        },
      ),

      body: products.when(
        loading: () =>
            const CircularProgressIndicator().center(),

        error: (error, stackTrace) => <Widget>[
          const Icon(
            Icons.error_outline,
            size: 48,
          ),

          const Text('Unable to load products')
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
          mainAxisAlignment: MainAxisAlignment.center,
          separator: const SizedBox(height: 16),
        ).center(),

        data: (items) {
          final categoryMap = <int, Category>{
            for (final product in items)
              if (product.category != null)
                product.category!.id: product.category!,
          };

          final categories = categoryMap.values.toList();

          final filtered = items.where((product) {
            return selectedCategory == null ||
                product.category?.id == selectedCategory;
          }).toList();

          return <Widget>[
            CategorySelector(categories: categories),

            ProductGrid(
              products: filtered,
            ).expanded(),
          ].toColumn(
            crossAxisAlignment: CrossAxisAlignment.stretch,
          );
        },
      ),
    );
  }
}