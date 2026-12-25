import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ApartmentsModel {
  List<ApartmentModel>? result = [];
  ApartmentsModel({this.result});
  ApartmentsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(ApartmentModel.fromJson(v));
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

class ApartmentModel {
  const ApartmentModel({
    required this.id,
    required this.name,
    required this.sectionId,
    required this.sectionName,
    required this.roomNumber,
    required this.description,
  });

  final int id;

  final String name;

  final int sectionId;

  final String sectionName;

  final int roomNumber;

  final String description;

/*  static final List<ApartmentModel> apartmentDummyData = [
    ApartmentModel(1, 'apartment1', 1, 'sectionName', 1, 'descreption')
  ];*/
  static final List<String> buildingColumns = [
    // 'id',
    StringsManager.name.tr(),
    // 'Section id',
    StringsManager.section_name.tr(),
    StringsManager.room_number.tr(),
    StringsManager.description.tr(),
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        // DataGridCell(columnName: 'Section id', value: sectionId),
        DataGridCell(columnName: 'Section Name', value: sectionName),
        DataGridCell(columnName: 'Room number', value: roomNumber),
        DataGridCell(columnName: 'Description', value: description),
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
              child: Text(
                StringsManager.name.tr(),
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),
/*      GridColumn(
          columnName: 'Section id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text(
                'Section id',
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),*/
      GridColumn(
          columnName: 'Section Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(
                StringsManager.section_name.tr(),
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),
      GridColumn(
          columnName: 'Room number',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(
                StringsManager.room_number.tr(),
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),
      GridColumn(
          columnName: 'Description',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(
                StringsManager.description.tr(),
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657)),
              ))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (sectionName.contains(searchWord) ||
        name.contains(searchWord) ||
        roomNumber.toString().contains(searchWord) ||
        description.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'sectionId': sectionId,
      'sectionName': sectionName,
      'roomNumber': roomNumber,
      'description': description,
    };
  }

  factory ApartmentModel.fromJson(Map<String, dynamic> map) {
    return ApartmentModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      sectionId: map['sectionId']?.toInt() ?? 0,
      sectionName: map['sectionName'] ?? '',
      roomNumber: map['roomNumber']?.toInt() ?? 0,
      description: map['description'] ?? '',
    );
  }
}
