import 'package:flutter/material.dart';
import 'package:flutter_custom_pagination/flutter_custom_pagination.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../controllers/product_list_controller.dart';

class CustomPagination extends StatelessWidget {
  const CustomPagination({super.key, required this.controller});

  final ProductListController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => FlutterCustomPagination(
        currentPage: controller.currentPage.value,
        limitPerPage: controller.pageLimit.value,
        totalDataCount: controller.totalDataCount.value,
        onPreviousPage: (page) => controller.onChangePage(
          page,
          controller.searchTextController.text.trim(),
          controller.statusTextController.text.trim(),
        ),
        onNextPage: (page) => controller.onChangePage(
          page,
          controller.searchTextController.text.trim(),
          controller.statusTextController.text.trim(),
        ),
        onBackToFirstPage: (page) => controller.onChangePage(
          page,
          controller.searchTextController.text.trim(),
          controller.statusTextController.text.trim(),
        ),
        onGoToLastPage: (page) => controller.onChangePage(
          page,
          controller.searchTextController.text.trim(),
          controller.statusTextController.text.trim(),
        ),
        textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: LColors.black,
          fontSize: Sizes.fontSizeSm,
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        previousPageIcon: Iconsax.arrow_square_left,
        backToFirstPageIcon: Iconsax.previous,
        nextPageIcon: Iconsax.arrow_right,
        goToLastPageIcon: Iconsax.next4,
      ),
    );
  }
}
