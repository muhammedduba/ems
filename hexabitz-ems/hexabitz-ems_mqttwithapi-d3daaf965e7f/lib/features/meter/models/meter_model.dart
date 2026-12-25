import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/strings_manager/strings_manager.dart';

class MetersModel {
  List<MeterModel>? result = [];
  MetersModel({this.result});
  MetersModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(MeterModel.fromJson(v));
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

class MeterModel {
  const MeterModel({
    required this.id,
    required this.name,
    required this.serialNumber,
    required this.registrationDate,
    required this.outOfServiceDate,
    required this.modBusAddress,
    required this.buildingId,
    required this.buildingName,
    this.apartmentId,
    this.apartmentName,
    this.commonLocationId,
    this.commonLocationName,
    this.parentMeterId,
    this.parentMeterName,
    required this.tagId,
    required this.tagName,
    required this.dbId,
    required this.dbName,
    required this.parameterGroupId,
    required this.parameterGroupName,
    required this.emsInterfaceId,
    required this.emsInterfaceName,
    required this.meterTypeId,
    required this.meterTypeName,
  });

  final int id;

  final String name;

  final int serialNumber;

  final String registrationDate;

  final String outOfServiceDate;

  final int modBusAddress;

  final int emsInterfaceId;

  final String emsInterfaceName;

  final int? meterTypeId;

  final String? meterTypeName;

  final int? buildingId;

  final String? buildingName;

  final int? apartmentId;

  final String? apartmentName;

  final int? commonLocationId;

  final String? commonLocationName;

  final int? parentMeterId;

  final String? parentMeterName;

  final int tagId;

  final String tagName;

  final int dbId;

  final String dbName;

  final int parameterGroupId;

  final String parameterGroupName;
  static final List<String> meterColumns = [
    // 'id',
    StringsManager.name.tr(),
    StringsManager.parent_meter_name.tr(),
    StringsManager.serial_number.tr(),
    StringsManager.registration_date.tr(),
    StringsManager.out_of_service_date.tr(),
    StringsManager.mod_bus_address.tr(),
    // 'building Id',
    StringsManager.building_name.tr(),
    // 'apartment Id',
    StringsManager.apartment_name.tr(),
    // 'common Location Id',
    StringsManager.common_location_name.tr(),
    // 'tag Id',
    StringsManager.tag_name.tr(),
    // 'db Id',
    StringsManager.db_name.tr(),
    // 'parameter Group Id',
    StringsManager.parameter_group_name.tr(),
    // 'Interface Id',
    StringsManager.interface_name.tr(),
    // 'Meter Type Id',
    StringsManager.meter_type_name.tr(),
  ];
  static final List<String> meterLabels = [
    'MetaData',
    'Location',
    'Communication Details',
    'Details'
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        DataGridCell(columnName: 'Parent Meter Name', value: parentMeterName),
        DataGridCell(columnName: 'Serial Number', value: serialNumber),
        DataGridCell(columnName: 'Registration Date', value: registrationDate),
        DataGridCell(
            columnName: 'Out of Service Date', value: outOfServiceDate),
        DataGridCell(columnName: 'Mod Bus Address', value: modBusAddress),
        //DataGridCell(columnName: 'Building id', value: buildingId),
        DataGridCell(columnName: 'Building Name', value: buildingName),
        //DataGridCell(columnName: 'Apartment id', value: apartmentId),
        DataGridCell(columnName: 'Apartment Name', value: apartmentName),
        DataGridCell(
            columnName: 'Common Location Name', value: commonLocationName),
        //DataGridCell(columnName: 'Common Location id', value: commonLocationId),
        //DataGridCell(columnName: 'Tag id', value: tagId),
        DataGridCell(columnName: 'Tag Name', value: tagName),
        //DataGridCell(columnName: 'DB id', value: dbId),
        DataGridCell(columnName: 'DB Name', value: dbName),
        //DataGridCell(columnName: 'Parameter Group id', value: parameterGroupId),
        DataGridCell(
            columnName: 'Parameter Group Name', value: parameterGroupName),
        //DataGridCell(columnName: 'Interface id', value: emsInterfaceId),
        DataGridCell(columnName: 'Interface Name', value: emsInterfaceName),
        //DataGridCell(columnName: 'Meter Type id', value: meterTypeId),
        DataGridCell(columnName: 'Meter Type Name', value: meterTypeName),
      ],
    );
  }

  bool checkObjectMatch(String searchWord) {
    if (apartmentId.toString().contains(searchWord) ||
        apartmentName!.contains(searchWord) ||
        commonLocationName!.contains(searchWord) ||
        parameterGroupName.contains(searchWord) ||
        name.contains(searchWord) ||
        serialNumber.toString().contains(searchWord) ||
        tagName.contains(searchWord) ||
        dbName.contains(searchWord) ||
        serialNumber.toString().contains(searchWord) ||
        registrationDate.toString().contains(searchWord) ||
        outOfServiceDate.toString().contains(searchWord)) {
      return true;
    }
    return false;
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
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Parent Meter Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.parent_meter_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Serial Number',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.serial_number.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Registration Date',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.registration_date.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Out of Service Date',
          width: visibility[4] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.out_of_service_date.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Mod Bus Address',
          width: visibility[5] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.mod_bus_address.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Building Name',
          width: visibility[6] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.building_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Apartment Name',
          width: visibility[7] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.apartment_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Common Location Name',
          width: visibility[8] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.common_location_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Tag Name',
          width: visibility[9] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.tag_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'DB Name',
          width: visibility[10] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.db_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Parameter Group Name',
          width: visibility[11] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.parameter_group_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Interface Name',
          width: visibility[12] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.interface_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Meter Type Name',
          width: visibility[13] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(5.0),
              alignment: Alignment.center,
              child: Text(StringsManager.meter_type_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'serialNumber': serialNumber,
      //'registrationDate': rd,
      //'outOfServiceDate': oOsd,
      'modBusAddress': modBusAddress,
      'emsInterfaceId': emsInterfaceId,
      'emsInterfaceName': emsInterfaceName,
      //'meterTypeId': meterTypeId,
      //'meterTypeName': meterTypeName,
      //'buildingId': buildingId,
      //'buildingName': buildingName,
      'apartmentId': apartmentId,
      'apartmentName': apartmentName,
      //'commonLocationId': commonLocationId,
      'commonLocationName': commonLocationName,
      'parentMeterId': parentMeterId,
      //'parentMeterName': apartmentName,
      'tagId': tagId,
      'tagName': tagName,
      'dbId': dbId,
      'dbName': dbName,
      'parameterGroupId': parameterGroupId,
      'parameterGroupName': parameterGroupName,
    };
  }

  factory MeterModel.fromJson(Map<String, dynamic> map) {
    return MeterModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      serialNumber: map['serialNumber']?.toInt() ?? 0,
      registrationDate: DateFormat(' dd/MM/y - kk:mm:ss')
          .format(DateTime.parse(map['registrationDate'])),
      outOfServiceDate: (map['outOfServiceDate'] == "0001-01-01T00:00:00")
          ? '-'
          : DateFormat(' dd/MM/y - kk:mm:ss')
              .format(DateTime.parse(map['outOfServiceDate'])),
      modBusAddress: map['modBusAddress']?.toInt() ?? 0,
      emsInterfaceId: map['emsInterfaceId']?.toInt() ?? 0,
      emsInterfaceName: map['emsInterfaceName'] ?? '',
      meterTypeId: map['meterTypeId']?.toInt() ?? 0,
      meterTypeName: map['meterType'] ?? '-',
      buildingId: map['buildingId']?.toInt() ?? 0,
      buildingName: map['buildingName'] ?? '',
      apartmentId: map['apartmentId']?.toInt(),
      apartmentName: map['apartmentName'] ?? '-',
      commonLocationId: map['commonLocationId']?.toInt(),
      commonLocationName: map['commonLocationName'] ?? '-',
      parentMeterId: map['parentMeterId']?.toInt(),
      parentMeterName: map['parentMeterName'] ?? '-',
      tagId: map['tagId']?.toInt() ?? 0,
      tagName: map['tagName'] ?? '',
      dbId: map['dbId']?.toInt() ?? 0,
      dbName: map['dbName'] ?? '',
      parameterGroupId: map['parameterGroupId']?.toInt() ?? 0,
      parameterGroupName: map['parameterGroupName'] ?? '',
    );
  }
}
