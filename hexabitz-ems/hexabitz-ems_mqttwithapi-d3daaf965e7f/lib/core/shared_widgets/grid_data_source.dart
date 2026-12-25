import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/edit_row_dialog.dart';
import 'package:ems/core/shared_widgets/grid_options_row.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_panel.dart';
import 'package:ems/core/design/ems_tokens.dart';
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
      final isState = e.columnName == StringsManager.is_initialized.tr();
      return Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: e.columnName == 'buttonColumn'
            ? GridOptionsRow(
                pageName: pageName,
                rowIndex: dynamicGridData
                    .indexWhere((element) => element.id == e.value),
                deleteRow: deleteRow,
                editRow: editRow,
                content: content,
                resetRow: resetRow)
            : isState
                ? EmsPill(
                    label: e.value.toString(),
                    color: (e.value == true)
                        ? EmsColors.success
                        : EmsColors.danger)
                : Text(
                    e.value.toString(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: Theme.of(ctx)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: EmsColors.ink),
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
