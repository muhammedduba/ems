import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/edit_row_dialog.dart';
import 'package:ems/core/shared_widgets/grid_options_row.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../features/adminstration/models/permissions_model.dart';

class GridDataSource extends DataGridSource {
  /// Creates the employee data source class with required details.
  GridDataSource({
    required this.dynamicGridData,
    required this.ctx,
    required this.pageName,
    required this.editRow,
    required this.resetRow,
    required this.deleteRow,
    required this.content,
  }) {
    buildDataGridRows();
  }

  List<DataGridRow> _gridData = [];
  List<dynamic> dynamicGridData;
  BuildContext ctx;
  String pageName;
  Function editRow;
  Function resetRow;
  Function deleteRow;
  Content? content;

  @override
  List<DataGridRow> get rows => _gridData;

  void buildDataGridRows() {
    _gridData =
        dynamicGridData.map<DataGridRow>((e) => e.getDataRow()).toList();
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
        cells: row.getCells().map<Widget>((e) {
      return Container(
        color: Colors.blue[50],
        alignment: Alignment.center,
        //padding: const EdgeInsets.all(8.0),
        child: e.columnName == 'buttonColumn'
            ? GridOptionsRow(
                pageName: pageName,
                rowIndex: dynamicGridData
                    .indexWhere((element) => element.id == e.value),
                deleteRow: deleteRow,
                editRow: editRow,
                content: content,
                resetRow: resetRow)
            //SizedBox(
            //     child: ElevatedButton(
            //         onPressed: () {
            //           int index = dynamicGridData
            //               .indexWhere((element) => element.id == e.value);
            //           print(index);
            //           showEditRowOverlay(
            //               ctx, pageName, index, editRow, resetRow, deleteRow);
            //         },
            //         style: ButtonStyle(
            //             backgroundColor: MaterialStateColor.resolveWith(
            //                 (states) => Colors.green.shade600)),
            //         child: Icon(
            //           Icons.more_horiz,
            //         )),
            //   )
            : Text(
                e.value.toString(),
                style: e.columnName == StringsManager.is_initialized.tr()
                    ? TextStyle(
                        color: (e.value == true)
                            ? Colors.green.shade600
                            : Colors.redAccent)
                    : const TextStyle(),
              ),
      );
    }).toList());
  }

  void updateDataGridSource() {
    notifyListeners();
  }

  // Future<bool> handlePageChange(int oldPageIndex, int newPageIndex) async {
  //   int startIndex = newPageIndex * _rowsPerPage;
  //   int endIndex = startIndex + _rowsPerPage;
  //   if (startIndex < _orders.length && endIndex <= _orders.length) {
  //     await Future.delayed(Duration(milliseconds: 2000));
  //     _paginatedOrders =
  //         _orders.getRange(startIndex, endIndex).toList(growable: false);
  //     buildPaginatedDataGridRows();
  //     notifyListeners();
  //   } else {
  //     _paginatedOrders = [];
  //   }

  //   return true;
  // }
}
