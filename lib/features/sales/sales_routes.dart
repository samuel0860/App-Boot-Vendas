import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'catalog_screens.dart';
import 'customers_screens.dart';
import 'orders_screens.dart';
import 'sales_bot_screen.dart';
import 'sales_hub_screen.dart';

/// Rotas do bot de vendas e do catálogo (abrem por cima da barra inferior).
List<RouteBase> salesRoutes(GlobalKey<NavigatorState> root) => [
      GoRoute(parentNavigatorKey: root, path: '/sales', builder: (_, _) => const SalesHubScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/bot', builder: (_, _) => const SalesBotScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/products', builder: (_, _) => const ProductsScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/plans', builder: (_, _) => const SalesPlansScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/categories', builder: (_, _) => const CategoriesScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/coupons', builder: (_, _) => const CouponsScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/orders', builder: (_, _) => const OrdersScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/payments', builder: (_, _) => const PaymentsScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/subscriptions', builder: (_, _) => const SubscriptionsScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/customers', builder: (_, _) => const CustomersScreen()),
      GoRoute(parentNavigatorKey: root, path: '/sales/funnel', builder: (_, _) => const FunnelScreen()),
    ];
