import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';

class TableSearchHeader extends StatelessWidget {
  const TableSearchHeader({
    super.key,
    this.searchController,
    this.fromDateController,
    this.toDateController,
    this.onSearchPressed,
    this.onFromDateChanged,
    this.onToDateChanged,
  });

  final TextEditingController? searchController;
  final TextEditingController? fromDateController;
  final TextEditingController? toDateController;
  final Function()? onSearchPressed;
  final Function()? onFromDateChanged;
  final Function()? onToDateChanged;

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
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Sizes.sm),
                child: TextFormField(
                  controller: fromDateController,
                  onTap: onFromDateChanged,
                  readOnly: true,
                  decoration: inputDecoration.copyWith(
                    hintText: 'Select From Date',
                    prefixIcon: Icon(Iconsax.calendar_1, size: Sizes.iconMd),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Sizes.sm),
                child: TextFormField(
                  controller: toDateController,
                  readOnly: true,
                  onTap: onToDateChanged,
                  decoration: inputDecoration.copyWith(
                    hintText: 'Select To Date',
                    prefixIcon: Icon(Iconsax.calendar_2, size: Sizes.iconMd),
                  ),
                ),
              ),
            ),
            Expanded(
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
                controller: fromDateController,
                onTap: onFromDateChanged,
                readOnly: true,
                decoration: inputDecoration.copyWith(
                  hintText: 'Select From Date',
                  prefixIcon: Icon(Iconsax.calendar_1, size: Sizes.iconMd),
                ),
              ),
            ),
            TextFormField(
              controller: toDateController,
              readOnly: true,
              onTap: onToDateChanged,
              decoration: inputDecoration.copyWith(
                hintText: 'Select To Date',
                prefixIcon: Icon(Iconsax.calendar_2, size: Sizes.iconMd),
              ),
            ),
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
