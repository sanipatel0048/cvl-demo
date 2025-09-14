import 'package:cvl/features/product_list/screens/all_products/table/table_source.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../common/widgets/data_table/paginated_data_table.dart';
import '../../../../../../utils/device/device_utility.dart';
import '../../../controllers/product_list_controller.dart';
import '../responsive_screens/widgets/custom_pagination.dart';

class ProductTable extends StatelessWidget {
  const ProductTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProductListController.instance;

    return Obx(() {
      final firstRowIndex = (controller.currentPage.value - 1) * 10;

      return Column(
        children: [
          LPaginatedDataTable(
            minWidth: 1600,
            initialFirstRowIndex: firstRowIndex,
            columns: [
              DataColumn2(label: Text('S.No'), fixedWidth: 50),
              DataColumn2(
                label: Text('HS Code\n(8-digit)'),
                size: ColumnSize.S,
              ),
              DataColumn2(label: Text('Item Description'), size: ColumnSize.M),
              DataColumn2(label: Text('BCD %'), fixedWidth: 60),
              DataColumn2(
                label: Text('SWS %\n(usually 10% of BCD)'),
                size: ColumnSize.L,
              ),
              DataColumn2(label: Text('AIDC\n(rate)'), size: ColumnSize.S),
              DataColumn2(
                label: Text('AIDC Type\n(% or ₹/unit)'),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text('Health Cess %\n(if any)'),
                size: ColumnSize.M,
              ),
              DataColumn2(
                label: Text('Compensation Cess %\n(if any)'),
                size: ColumnSize.L,
              ),
              DataColumn2(label: Text('IGST %'), size: ColumnSize.S),
              DataColumn2(
                label: Text('Preferential Scheme\n(FTA/CEPA)'),
                size: ColumnSize.L,
              ),
              DataColumn2(
                label: Text('Notification Ref(s)'),
                size: ColumnSize.L,
              ),
              DataColumn2(
                label: Text('Effective Date\n(YYYY-MM-DD)'),
                size: ColumnSize.L,
              ),
            ],
            rows: ProductRows(context: context).getProductRows(controller),
          ),

          (DeviceUtils.isDesktopScreen(context) ||
                  DeviceUtils.isTabletScreen(context))
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [CustomPagination(controller: controller)],
                )
              : Column(children: [CustomPagination(controller: controller)]),
        ],
      );
    });
  }
}
