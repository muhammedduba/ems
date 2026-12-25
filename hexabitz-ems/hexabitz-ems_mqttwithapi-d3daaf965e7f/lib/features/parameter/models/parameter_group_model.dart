import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import 'package:ems/core/shared_widgets/models/entryRow.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ParameterGroupsModel {
  List<ParameterGroupModel>? result = [];
  ParameterGroupsModel({this.result});
  ParameterGroupsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(ParameterGroupModel.fromJson(v));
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

class ParameterGroupModel {
  const ParameterGroupModel({
    required this.id,
    required this.name,
    required this.meterTypeId,
    required this.meterTypeName,
    required this.startRegister,
    required this.endRegister,
  });

  final int id;

  final String name;

  final int meterTypeId;

  final String meterTypeName;

  final int startRegister;

  final int endRegister;

/*  static final List<ParameterGroupModel> parameterGroupDummyData = [
    ParameterGroupModel(1, 'name', 1, 'meterTypename', 12, 2626)
  ];*/

  static final List<String> parameterGroupColumns = [
    StringsManager.name.tr(),
    StringsManager.meter_type_name.tr(),
    StringsManager.start_register.tr(),
    StringsManager.end_register.tr()
  ];

  static final List<RowEntry> rowEntry = [
    RowEntry(columnName: 'Name', isDropdown: false),
    RowEntry(columnName: 'Meter Type Name', isDropdown: false),
    RowEntry(columnName: 'Start Register', isDropdown: false),
    RowEntry(columnName: 'End Register', isDropdown: false),
  ];

  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        DataGridCell(columnName: 'Meter Type Name', value: meterTypeName),
        DataGridCell(columnName: 'Start Register', value: startRegister),
        DataGridCell(columnName: 'End Register', value: endRegister),
      ],
    );
  }

  static List<GridColumn> getGridColumns(List<bool> visibility) {
    return [
      GridColumn(
          columnName: 'buttonColumn',
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.options.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
/*      GridColumn(
          columnName: 'Meter Type id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('Meter Type id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'Meter Type Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.meter_type_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Start Register',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.start_register.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'End Register',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.end_register.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) ||
        meterTypeId.toString().contains(searchWord) ||
        startRegister.toString().contains(searchWord) ||
        endRegister.toString().contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'meterTypeId': meterTypeId,
      'meterTypeName': meterTypeName,
      'startRegister': startRegister,
      'endRegister': endRegister,
    };
  }

  factory ParameterGroupModel.fromJson(Map<String, dynamic> map) {
    return ParameterGroupModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      meterTypeId: map['meterTypeId']?.toInt() ?? 0,
      meterTypeName: map['meterTypeName'] ?? '',
      startRegister: map['startRegister']?.toInt() ?? 0,
      endRegister: map['endRegister']?.toInt() ?? 0,
    );
  }
}
