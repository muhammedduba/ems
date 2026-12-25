import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import 'package:ems/core/shared_widgets/models/entryRow.dart';

import '../../../core/strings_manager/strings_manager.dart';

class MeterTypesModel {
  List<MeterTypeModel>? result = [];
  MeterTypesModel({this.result});
  MeterTypesModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(MeterTypeModel.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MeterTypeModel {
  MeterTypeModel(this.id, this.name);

  final int id;
  final String name;

  static final List<String> meterTypeColumns = [StringsManager.name.tr()];
  static final List<RowEntry> rowEntry = [
    RowEntry(
      columnName: 'Name',
      isDropdown: false,
    )
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        // DataGridCell(columnName: 'id', value: id),
        DataGridCell(columnName: 'Name', value: name),
      ],
    );
  }

  static List<GridColumn> getGridColumns(List<bool> visibility) {
    return [
      // GridColumn(
      //     columnName: 'id',
      //     width: visibility[0] ? double.nan : 0.0,
      //     label: Container(
      //         padding: const EdgeInsets.all(16.0),
      //         alignment: Alignment.center,
      //         child: const Text('id',
      //             style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory MeterTypeModel.fromJson(Map<String, dynamic> map) {
    return MeterTypeModel(
      map['id'] ?? 0,
      map['name'] ?? '',
    );
  }
}
