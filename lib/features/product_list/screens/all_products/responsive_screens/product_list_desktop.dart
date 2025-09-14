import 'package:cvl/common/widgets/containers/rounded_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/data_table/table_header.dart';
import '../../../../../common/widgets/loaders/loader_animation.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../controllers/product_list_controller.dart';
import '../table/product_table.dart';

class ProductListDesktop extends StatelessWidget {
  const ProductListDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductListController>();

    controller.fetchData();

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Sizes.defaultSpace),
          child: RoundedContainer(
            child: Column(
              children: [
                //Common Header
                TableHeader(
                  buttonText: 'Export Outbound List',
                  searchController: controller.searchTextController,
                  onSearchPressed: () {
                    controller.searchQuery(
                      controller.searchTextController.text,
                      controller.statusTextController.text,
                    );
                  },
                ),
                SizedBox(height: Sizes.spaceBtwItems),
                Obx(() {
                  if (controller.isLoading.value) {
                    return LoaderAnimation();
                  } else {
                    return ProductTable();
                  }
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
