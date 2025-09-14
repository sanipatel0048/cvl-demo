import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/api_constants.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../sidebar_controller.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({
    super.key,
    required this.route,
    required this.icon,
    required this.itemName,
  });

  final String route;
  final IconData icon;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    final menuController = Get.find<SidebarController>();

    return InkWell(
      onTap: () {
        if (itemName == 'Logout') {
          logout();
        } else {
          menuController.menuOnTap(context, route);
        }
      },
      onHover:
          (hovering) =>
              hovering
                  ? menuController.changeHoverItem(route)
                  : menuController.changeHoverItem(''),
      child: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(vertical: Sizes.xs),
          child: Container(
            decoration: BoxDecoration(
              color:
                  menuController.isActive(route)
                      ? LColors
                          .primary // active: primary color
                      : menuController.isHovering(route)
                      ? LColors.grey
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(Sizes.cardRadiusMd),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //Icon
                Padding(
                  padding: const EdgeInsets.only(
                    left: Sizes.lg,
                    top: Sizes.md,
                    bottom: Sizes.md,
                    right: Sizes.md,
                  ),
                  child:
                      menuController.isActive(route)
                          ? Icon(icon, color: LColors.white)
                          : Icon(
                            icon,
                            color:
                                menuController.isHovering(route)
                                    ? LColors.white
                                    : LColors.darkGrey,
                          ),
                ),

                //Text
                if (menuController.isActive(route) ||
                    menuController.isHovering(route))
                  Flexible(
                    child: Text(
                      itemName,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: LColors.white),
                    ),
                  )
                else
                  Flexible(
                    child: Text(
                      itemName,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: LColors.darkGrey),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
