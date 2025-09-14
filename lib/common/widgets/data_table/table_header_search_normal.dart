import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';

class TableHeaderSearchNormal extends StatelessWidget {
  const TableHeaderSearchNormal({
    super.key,
    this.searchController,
    this.onSearchPressed,
  });

  final TextEditingController? searchController;

  final Function()? onSearchPressed;

  @override
  Widget build(BuildContext context) {
    const double inputHeight = 48.0;
    final buttonStyle = ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(inputHeight),
      padding: const EdgeInsets.symmetric(horizontal: Sizes.md),
    );
    final inputDecoration = InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      constraints: const BoxConstraints(
        minHeight: inputHeight,
        maxHeight: inputHeight,
      ),
    );
    return DeviceUtils.isDesktopScreen(context) ||
            DeviceUtils.isTabletScreen(context)
        ? Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: DeviceUtils.isDesktopScreen(context) ? 3 : 1,
              child: SizedBox(),
            ),

            Expanded(
              flex: 2,
              child: TextFormField(
                controller: searchController,
                decoration: inputDecoration.copyWith(
                  hintText: 'Search here...',
                  prefixIcon: Icon(Iconsax.search_normal, size: Sizes.iconMd),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: Sizes.sm),
                child: ElevatedButton(
                  onPressed: onSearchPressed,
                  style: buttonStyle,
                  child: Text('Search'),
                ),
              ),
            ),
          ],
        )
        : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Sizes.sm),
              child: TextFormField(
                controller: searchController,
                decoration: inputDecoration.copyWith(
                  hintText: 'Search here...',
                  prefixIcon: Icon(Iconsax.search_normal, size: Sizes.iconMd),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: onSearchPressed,
              style: buttonStyle,
              child: Text('Search'),
            ),
          ],
        );
  }
}
