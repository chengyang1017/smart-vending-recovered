import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:kiosk/features/cart/providers/cart_provider.dart';

void main() {
  test('Cart is initially empty', () {
    final container = ProviderContainer();

    addTearDown(container.dispose);

    expect(
      container.read(cartProvider),
      isEmpty,
    );
  });
}