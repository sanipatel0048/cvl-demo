import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../features/product_list/controllers/product_list_controller.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';

class TableHeader extends StatelessWidget {
  const TableHeader({
    super.key,
    required this.buttonText,
    this.searchController,
    this.onSearchPressed,
  });

  final String buttonText;

  final TextEditingController? searchController;
  final Function()? onSearchPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductListController>();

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
    return DeviceUtils.isDesktopScreen(context)
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: Sizes.sm,
            children: [
              Flexible(
                flex: 4,
                child: TextFormField(
                  controller: searchController,
                  decoration: inputDecoration.copyWith(
                    hintText: 'Search Product',
                    prefixIcon: Icon(Iconsax.search_normal, size: Sizes.iconMd),
                  ),
                ),
              ),

              Flexible(
                flex: 1,
                child: ElevatedButton(
                  onPressed: onSearchPressed,
                  style: buttonStyle,
                  child: Text('Search'),
                ),
              ),
              Flexible(
                flex: 1,
                child: Obx(() {

                  return ElevatedButton.icon(
                    icon: controller.isExporting.value
                        ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(Iconsax.export),
                    onPressed: controller.isExporting.value
                        ? null
                        : controller.onExportPressed, // delegate to controller
                    style: buttonStyle,
                    label: controller.isExporting.value
                        ? const Text("Exporting...")
                        : Text(buttonText),
                  );
                }),
              ),

            ],
          )
        : DeviceUtils.isTabletScreen(context)
        ? Column(
            spacing: Sizes.sm,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: Sizes.sm,
                children: [
                  Flexible(
                    flex: 2,
                    child: TextFormField(
                      controller: searchController,
                      decoration: inputDecoration.copyWith(
                        hintText: 'Search Product',
                        prefixIcon: Icon(
                          Iconsax.search_normal,
                          size: Sizes.iconMd,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: onSearchPressed,
                      style: buttonStyle,
                      child: Text('Search'),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Obx(() {

                      return ElevatedButton.icon(
                        icon: controller.isExporting.value
                            ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                            : const Icon(Iconsax.export),
                        onPressed: controller.isExporting.value
                            ? null
                            : controller.onExportPressed, // delegate to controller
                        style: buttonStyle,
                        label: controller.isExporting.value
                            ? const Text("Exporting...")
                            : Text(buttonText),
                      );
                    }),
                  ),

                ],
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Sizes.xs,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Sizes.sm),
                child: TextFormField(
                  controller: searchController,
                  decoration: inputDecoration.copyWith(
                    hintText: 'Search Product',
                    prefixIcon: Icon(Iconsax.search_normal, size: Sizes.iconMd),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Sizes.sm),
                child: ElevatedButton(
                  onPressed: onSearchPressed,
                  style: buttonStyle,
                  child: Text('Search'),
                ),
              ),
              Obx(() {

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal:Sizes.sm),
                  child: ElevatedButton.icon(
                    icon: controller.isExporting.value
                        ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(Iconsax.export),
                    onPressed: controller.isExporting.value
                        ? null
                        : controller.onExportPressed, // delegate to controller
                    style: buttonStyle,
                    label: controller.isExporting.value
                        ? const Text("Exporting...")
                        : Text(buttonText),
                  ),
                );
              }),

            ],
          );
  }
}
