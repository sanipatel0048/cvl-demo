import 'package:cvl/features/dashboard/screens_dashboard/responsive_screens/demo_page.dart';
import 'package:cvl/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../common/widgets/login_signup/screens_login/login.dart';
import '../features/dashboard/screens_dashboard/dashboard.dart';
import '../features/product_list/screens/all_products/product_list.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  initialLocation: Routes.login,
  navigatorKey: navigatorKey,

  routes: [
    GoRoute(path: Routes.login, builder: (context, state) => Login()),
    GoRoute(
      path: Routes.dashboard,
      pageBuilder: (context, state) => NoTransitionPage(child: Dashboard()),
    ),

    ///product list Module
    GoRoute(
      path: Routes.productList,
      pageBuilder: (context, state) => NoTransitionPage(child: ProductList()),
    ),
    GoRoute(
      path: Routes.printDemo,
      pageBuilder: (context, state) => NoTransitionPage(child: PrinterPage()),
    ),
  ],
  redirect: (context, state) {
    final isLoggedIn = GetStorage().read('token') != null;
    final isLoggingIn = state.fullPath == Routes.login;

    if (!isLoggedIn && !isLoggingIn) {
      return Routes.login;
    }
    if (isLoggedIn && isLoggingIn) {
      return Routes.dashboard;
    }
    return null;
  },
);
