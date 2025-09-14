import 'package:flutter/material.dart';
import 'package:flutter_custom_pagination/flutter_custom_pagination_options.dart';
import 'package:get/get.dart';

import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/constants/text_strings.dart';
import '../../../../controllers/product_list_controller.dart';

class CustomPaginationOptions extends StatelessWidget {
  const CustomPaginationOptions({super.key, required this.controller});

  final ProductListController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => FlutterCustomPaginationOptions(
        limitPerPage: controller.pageLimit.value,
        backgroundColor: Theme.of(context).colorScheme.surface,
        onPageLimitChanged: controller.onPageLimitChanged,
        pageLimitOptions: controller.pageLimitOptions,
        textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: LColors.primary,
          fontSize: Sizes.fontSizeSm,
        ),
        text: Texts.itemPerPage,
      ),
    );
  }
}
