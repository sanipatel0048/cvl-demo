import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:universal_html/html.dart' as html;

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  const Header({
    super.key,
    this.scaffoldKey,
    required this.title,
    this.showBackButton = false,
  });

  //Global key to access the scaffold state
  final GlobalKey<ScaffoldState>? scaffoldKey;
  final String title;

  final bool? showBackButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: LColors.white,
        border: Border(bottom: BorderSide(color: LColors.grey, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Sizes.md,
        vertical: Sizes.sm,
      ),
      child: AppBar(
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(color: LColors.primary),
        centerTitle: false,
        titleSpacing: 0,
        //Title
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(color: LColors.primary),
        ),
        leading: Builder(
          builder: (context) {
            // Show back button if enabled
            if (showBackButton == true &&
                DeviceUtils.isDesktopScreen(context)) {
              return IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  // This works like browser back: pops current route
                  if (kIsWeb) {
                    html.window.history.back();
                  }
                },
              );
            }

            // On mobile, show menu icon
            if (!DeviceUtils.isDesktopScreen(context)) {
              return IconButton(
                onPressed: () {
                  scaffoldKey?.currentState?.openDrawer();
                },
                icon: const Icon(Iconsax.menu),
              );
            }

            return const SizedBox.shrink(); // Nothing for desktop with no back
          },
        ),

      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(DeviceUtils.getAppBarHeight() + 15);
}
