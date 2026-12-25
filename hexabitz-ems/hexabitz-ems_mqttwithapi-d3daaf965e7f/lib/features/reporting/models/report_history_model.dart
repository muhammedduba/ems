import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ReportHistoryModel {
  ReportHistoryModel({
    required this.name,
    required this.path,
    required this.date,
  });

  final String name;
  final String path;
  final String date;

  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'Name', value: name),
        //DataGridCell(columnName: 'Path', value: path),
        DataGridCell(columnName: 'Date', value: date),
      ],
    );
  }

  static List<GridColumn> getGridColumns(
      {List<bool> visibility = const [true]}) {
    return [
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.name.tr(),
                  style: TextStyle(fontWeight: FontWeight.bold)))),
      GridColumn(
          columnName: 'Date',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.date.tr(),
                  style: TextStyle(fontWeight: FontWeight.bold)))),
    ];
  }
}
