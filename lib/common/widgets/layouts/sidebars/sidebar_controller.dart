import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../routes/router.dart';
import '../../../../routes/routes.dart';

class SidebarController extends GetxController {
  final activeItem = Routes.dashboard.obs;
  final hoverItem = ''.obs;

  //go router
  @override
  void onInit() {
    super.onInit();
    // Delay the access to context until the widget tree is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final currentRoute =
            router.routerDelegate.currentConfiguration.fullPath;
        changeActiveItem(currentRoute);
      } catch (e) {
        debugPrint("Error fetching current route: $e");
      }
    });
  }



  void changeActiveItem(String route) =>
      activeItem.value = _getMainModule(route);

  String _getMainModule(String route) {
    /// Logic to determine the main module (parent route)
    if (route.startsWith(Routes.productList)) return Routes.productList;

    return Routes.dashboard; // Default to dashboard if no match
  }

  void changeHoverItem(String route) {
    if (!isActive(route)) {
      hoverItem.value = route;
    }
  }

  bool isActive(String route) => activeItem.value == route;

  bool isHovering(String route) => hoverItem.value == route;

  // Go router
  void menuOnTap(BuildContext context, String route) {
    changeActiveItem(route);
    GoRouter.of(context).go(route);
  }
}
