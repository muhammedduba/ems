import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ReadingsModel {
  List<ReadingModel>? result = [];
  ReadingsModel({this.result});
  ReadingsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(ReadingModel.fromJson(v));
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

class ReadingModel {
  ReadingModel({
    required this.id,
    required this.meter,
    required this.parameter,
    required this.value,
    required this.date,
  });

  final int id;
  final String meter;
  final String parameter;
  final double value;
  final String date;

  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'Meter', value: meter),
        DataGridCell(columnName: 'Parameter', value: parameter),
        DataGridCell(columnName: 'Value', value: value),
        DataGridCell(columnName: 'Date', value: date),
      ],
    );
  }

  static List<GridColumn> getGridColumns(
      {List<bool> visibility = const [true]}) {
    return [
      GridColumn(
          columnName: 'Meter',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.meter.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Parameter',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.parameter.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Value',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.value.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Date',
          width: visibility[0] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.date.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'meter': meter,
      'parameter': parameter,
      'value': value,
      'date': date,
    };
  }

  factory ReadingModel.fromJson(Map<String, dynamic> map) {
    return ReadingModel(
      id: map['id']?.toInt() ?? 0,
      meter: map['meterName'] ?? '',
      parameter: map['parameterName'] ?? '',
      value: map['value'] ?? '',
      date: map['scheduling'] ?? '',
    );
  }
}
