import 'package:cvl/utils/helpers/helper_functions.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';

import '../../../../../../utils/constants/colors.dart';
import '../../../controllers/product_list_controller.dart';

class ProductRows {
  final BuildContext context;

  ProductRows({required this.context});

  List<DataRow2> getProductRows(ProductListController controller) {
    return List<DataRow2>.generate(controller.productList.length, (index) {
      final product = controller.productList[index];
      int globalIndex =
          ((controller.currentPage.value - 1) * controller.pageLimit.value) +
          index +
          1;
      return DataRow2(
        cells: [
          DataCell(
            Text(
              '$globalIndex',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.cTHVal == null ? '--' : product.cTHVal.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.itcDesc == null ? '--' : product.itcDesc.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.bcdRate == null ? '--' : product.bcdRate.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              '',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.aidcRate == null ? '--' : product.aidcRate.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              '',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.hlthRate == null ? '--' : product.hlthRate.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.cessRate == null ? '--' : product.cessRate.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.igstRate == null ? '--' : product.igstRate.toString(),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              '',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              '',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
          DataCell(
            Text(
              product.updatedAt == null || product.updatedAt!.isEmpty
                  ? '--'
                  : HelperFunctions.getFormattedDate(
                      DateTime.parse(product.updatedAt.toString()),
                    ),
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.apply(color: LColors.black),
            ),
          ),
        ],
      );
    });
  }
}
