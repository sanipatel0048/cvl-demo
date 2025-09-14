import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../routes/routes.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import 'menu/menu_item.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const BeveledRectangleBorder(),
      child: Container(
        decoration: const BoxDecoration(
          color: LColors.white,
          border: Border(right: BorderSide(color: LColors.grey, width: 1)),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Sizes.lg),
              Center(
                child: Image(image: AssetImage(Images.logoSmall), width: 176),
              ),
              const SizedBox(height: Sizes.spaceBtwSections),
              Padding(
                padding: const EdgeInsets.all(Sizes.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Texts.menu,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.apply(letterSpacingDelta: 1.2),
                    ),

                    //Menu Items
                    MenuItem(
                      route: Routes.dashboard,
                      icon: Iconsax.status,
                      itemName: Texts.dashboard,
                    ),
                    MenuItem(
                      route: Routes.productList,
                      icon: Iconsax.document,
                      itemName: Texts.productList,
                    ),
                    Text(
                      Texts.other,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.apply(letterSpacingDelta: 1.2),
                    ),
                    MenuItem(
                      route: Routes.login,
                      icon: Iconsax.logout,
                      itemName: Texts.logout,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
