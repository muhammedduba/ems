import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ParameterModel {
  final int id;
  final String name;

  final int parameterGroupId;
  final String parameterGroupName;
  final int parameterUnitId;
  final String parameterUnitName;
  final bool isEnergy;
  final int multiplyValue;
  //final int displayAs;
  //final String displayAsName;
  final String byteOrder;
  final int parameterType;
  final String parameterTypeName;

  const ParameterModel({
    required this.id,
    required this.name,
    required this.byteOrder,
    required this.multiplyValue,
    //required this.displayAs,
    required this.isEnergy,
    required this.parameterGroupId,
    required this.parameterGroupName,
    required this.parameterUnitId,
    required this.parameterUnitName,
    required this.parameterType,
    required this.parameterTypeName,
    //required this.displayAsName,
  });

/*  static final List<ParameterModel> parameterDummyData = [
    ParameterModel(1, 'name', 'parameterTypeName', 1, 'parameterGroupName', 1,
        'parameterUnitName', true, 2, 1, 'displayAsName', '15161')
  ];*/
  static final List<String> parameterColumns = [
    //'id',
    StringsManager.name.tr(),
    StringsManager.parameter_type_name.tr(),
    //'Parameter Group id',
    StringsManager.parameter_group_name.tr(),
    // 'parameter Unit id',
    StringsManager.parameter_unit_name.tr(),
    StringsManager.is_energy.tr(),
    StringsManager.multiply_value.tr(),
    // 'Display as id',
    //'Display as Name',
    StringsManager.byte_order.tr()
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        DataGridCell(
            columnName: 'Parameter Type Name', value: parameterTypeName),
        //DataGridCell(columnName: 'Parameter Unit id', value: parameterUnitId),
        //DataGridCell(columnName: 'parameter Group id', value: parameterGroupId),
        DataGridCell(
            columnName: 'parameter Group Name', value: parameterGroupName),
        DataGridCell(
            columnName: 'Parameter Unit Name', value: parameterUnitName),
        DataGridCell(columnName: 'is Energy', value: isEnergy),
        // DataGridCell(columnName: 'Display as id', value: isEnergy),
        //DataGridCell(columnName: 'Display as Name', value: displayAs),
        DataGridCell(columnName: 'Multiply Value', value: multiplyValue),
        DataGridCell(columnName: 'Byte Order', value: byteOrder),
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
              child:  Text(StringsManager.options.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Name',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Parameter Type Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(16.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.parameter_type_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
/*      GridColumn(
          columnName: 'Parameter Unit id',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child: const Text('Parameter Unit id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'parameter Group Name',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.parameter_group_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Parameter Unit Name',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.parameter_unit_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
/*      GridColumn(
          columnName: 'parameter Group id',
          width: visibility[5] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child: const Text('parameter Group id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/

      GridColumn(
          columnName: 'Is Energy',
          width: visibility[4] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.is_energy.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Multiply Value',
          width: visibility[5] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.multiply_value.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
/*      GridColumn(
          columnName: 'Divide Number',
          width: visibility[9] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child: const Text('Divide Number',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
/*      GridColumn(
          columnName: 'Display as id',
          width: visibility[10] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 16.0),
              alignment: Alignment.center,
              child: const Text('Divide Number',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'Byte Order',
          width: visibility[6] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.only(left: 8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.byte_order.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) ||
        parameterTypeName.contains(searchWord) ||
        parameterGroupName.contains(searchWord) ||
        parameterUnitName.contains(searchWord) ||
        multiplyValue.toString().contains(searchWord) ||
        byteOrder.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'parameterTypeName': parameterTypeName,
      'parameterGroupId': parameterGroupId,
      'parameterGroupName': parameterGroupName,
      'parameterUnitId': parameterUnitId,
      'parameterUnitName': parameterUnitName,
      'isEnergy': isEnergy,
      'multiplyValue': multiplyValue,
      //'displayAs': displayAs,
      //'displayAsName': displayAsName,
      'byteOrder': byteOrder,
      'parameterType': parameterType,
    };
  }

  factory ParameterModel.fromJson(Map<String, dynamic> map) {
    return ParameterModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      parameterTypeName: map['parameterTypeName'] ?? '',
      parameterGroupId: map['parameterGroupId']?.toInt() ?? 0,
      parameterGroupName: map['parameterGroupName'] ?? '',
      parameterUnitId: map['parameterUnitId']?.toInt() ?? 0,
      parameterUnitName: map['parameterUnitName'] ?? '',
      isEnergy: map['isEnergy'] ?? false,
      multiplyValue: map['multiplyValue']?.toInt() ?? 0,
      //displayAs: map['displayAs']?.toInt() ?? 0,
      //displayAsName: map['displayAsName'] ?? '',
      byteOrder: map['byteOrder'] ?? '',
      parameterType: map['parameterType']?.toInt() ?? 0,
    );
  }
}
