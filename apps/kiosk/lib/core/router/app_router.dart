import 'package:go_router/go_router.dart';

import '../../features/home/screens/home_screen.dart';
import '../../features/checkout/screens/checkout_screen.dart';
import '../../features/payment/screens/payment_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),

    GoRoute(
      path: '/checkout',
      builder: (context, state) => const CheckoutScreen(),
    ),

    GoRoute(
      path: '/payment',
      builder: (context, state) => const PaymentScreen(),
    ),
  ],
);