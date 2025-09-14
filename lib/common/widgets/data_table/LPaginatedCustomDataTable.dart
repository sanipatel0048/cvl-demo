import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';
import '../loaders/animation_loader.dart';


class LPaginatedCustomDataTable extends StatelessWidget {
  const LPaginatedCustomDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.rowsPerPage = 5,
    this.sortColumnIndex,
    this.dataRowHeight = Sizes.lg * 2,
    this.sortAscending = true,
    this.minWidth = 550,
    this.tableHeight = 400,
    this.initialFirstRowIndex = 0,
  });

  // to sort data table in ascending and descending order
  final bool sortAscending;

  //index of column to sort by
  final int? sortColumnIndex;

  //number of rows per page
  final int rowsPerPage;

  // data source for the table
  final List<DataRow> rows;

  // list of columns to display in the table
  final List<DataColumn> columns;

  // Height of each data row in the datatable
  final double dataRowHeight;

  // Minimum width of the table
  final double minWidth;

  //Table height
  final double tableHeight;

  final int initialFirstRowIndex;

  @override
  Widget build(BuildContext context) {
    return SelectableRegion(
      selectionControls: materialTextSelectionControls,
      child: SizedBox(
        height: tableHeight,
        child: Theme(
          data: Theme.of(context).copyWith(
            cardTheme: CardThemeData(color: Colors.white, elevation: 0),
          ),
          child: DataTable2(
            rows: rows,
            // Rows & Columns
            columns: columns,
            columnSpacing: DeviceUtils.isDesktopScreen(context) ? 8 : 4,
            minWidth: DeviceUtils.isDesktopScreen(context) ? minWidth : 550,
            dividerThickness: 0,
            horizontalMargin: 8,
            dataRowHeight: dataRowHeight,

            // checkbox
            showCheckboxColumn: false,

            //Header Design
            headingTextStyle: Theme.of(context).textTheme.titleMedium,
            headingRowColor: WidgetStateProperty.resolveWith(
              (states) => LColors.primaryBackground,
            ),
            headingRowDecoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Sizes.borderRadiusMd),
                topRight: Radius.circular(Sizes.borderRadiusMd),
              ),
            ),
            empty: AnimationLoaderWidget(
              text: 'Nothing Found',
              animation: Images.packageAnimation,
              height: 100,
              width: 100,
            ),
            border: TableBorder(horizontalInside: BorderSide(width: 0.1)),
            isHorizontalScrollBarVisible: true,
            isVerticalScrollBarVisible: true,
          ),
        ),
      ),
    );
  }
}
