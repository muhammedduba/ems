import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import 'package:ems/core/shared_widgets/models/entryRow.dart';

import '../../../core/strings_manager/strings_manager.dart';

class InterfacesModel {
  List<InterfaceModel>? result = [];
  InterfacesModel({this.result});
  InterfacesModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(InterfaceModel.fromJson(v));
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

class InterfaceModel {
  InterfaceModel({
    required this.id,
    required this.sn,
    required this.interfacePassword,
    required this.isInitialized,
    required this.name,
    required this.mac,
    required this.port,
    required this.iPv4,
    required this.iPv6,
    required this.buildingId,
    required this.buildingName,
    required this.readingsInterval,
    required this.communicationOptions,
    required this.connectionType,
    required this.connectionTypeName,
    required this.iP4Server,
    required this.withInitialization,
    this.networkName,
    this.networkPassword,
  });

  final int id;
  final int sn; //serial Number
  final String interfacePassword;
  final bool isInitialized;
  final String name;
  final int port;
  final String mac;
  final String iPv4;
  final String? iPv6;
  final int buildingId;
  final String buildingName;
  final int readingsInterval;
  final String communicationOptions;
  final int connectionType;
  final String connectionTypeName;
  final String iP4Server;
  final bool withInitialization;
  String? networkName;
  String? networkPassword;

  static final List<String> interfaceColumns = [
    StringsManager.name.tr(),
    StringsManager.serial_number.tr(),
    StringsManager.is_initialized.tr(),
    StringsManager.interface_password.tr(),
    StringsManager.port.tr(),
    StringsManager.mac_address.tr(),
    StringsManager.ipv4.tr(),
    StringsManager.ipv6.tr(),
    StringsManager.building_name.tr(),
    StringsManager.readings_interval.tr(),
    StringsManager.communication_options.tr(),
    StringsManager.ipv4_server.tr(),
  ];
  static final List<RowEntry> rowEntry = [
    RowEntry(columnName: 'Name', isDropdown: false),
    RowEntry(columnName: 'Serial Number', isDropdown: false),
    RowEntry(columnName: 'MAC Adress', isDropdown: false),
    RowEntry(columnName: 'ipV4', isDropdown: false),
    RowEntry(columnName: 'ipV6', isDropdown: false),
    RowEntry(columnName: 'Port', isDropdown: false),
    RowEntry(columnName: 'Building Name', isDropdown: true),
    RowEntry(columnName: 'ReadingsInterval', isDropdown: false),
    RowEntry(columnName: 'CommunicationOptions', isDropdown: false)
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        DataGridCell(columnName: 'Serial Number', value: sn),
        DataGridCell(columnName: 'is_initialized', value: isInitialized),
        DataGridCell(
            columnName: 'interface_password', value: interfacePassword),
        DataGridCell(columnName: 'Port', value: port),
        DataGridCell(columnName: 'mac_adress', value: mac),
        DataGridCell(columnName: 'ipV4', value: iPv4),
        DataGridCell(columnName: 'ipV6', value: iPv6),
        //DataGridCell(columnName: 'Building Id', value: buildingId),
        DataGridCell(columnName: 'Building Name', value: buildingName),
        DataGridCell(columnName: 'Readings Interval', value: readingsInterval),
        DataGridCell(
            columnName: 'Communication Options', value: communicationOptions),
        DataGridCell(columnName: 'Connection Type', value: connectionTypeName),
        DataGridCell(columnName: 'iP4 Server', value: iP4Server),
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
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Serial Number',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.serial_number.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'is_initialized',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.is_initialized.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'interface_password',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.interface_password.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Port',
          width: visibility[4] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.port.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'mac_adress',
          width: visibility[5] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.mac_address.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'ipV4',
          width: visibility[6] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.ipv4.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'ipV6',
          width: visibility[7] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.ipv6.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Building Name',
          width: visibility[8] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.building_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Readings Interval',
          width: visibility[9] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.readings_interval.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Communication Options',
          width: visibility[10] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.communication_options.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Connection Type',
          width: visibility[11] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.connection_type.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'iP4 Server',
          width: visibility[11] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child:  Text(StringsManager.ipv4_server.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    // if (id.contains(searchWord) || name.contains(searchWord)) {
    //   return true;
    // }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sn': sn,
      'interfacePassword': interfacePassword,
      'isInitialized': isInitialized,
      'name': name,
      'port': port,
      'mac': mac,
      'iPv4': iPv4,
      'iPv6': iPv6,
      'buildingId': buildingId,
      'buildingName': buildingName,
      'readingsInterval': readingsInterval,
      'communicationOptions': communicationOptions,
      'connectionType': connectionType,
      'iP4Server': iP4Server,
      'withInitialization': withInitialization,
      'networkName': networkName,
      'networkPassword': networkPassword,
    };
  }

  factory InterfaceModel.fromJson(Map<String, dynamic> map) {
    return InterfaceModel(
      id: map['id']?.toInt() ?? 0,
      sn: map['sn']?.toInt() ?? 0,
      interfacePassword: map['interfacePassword'] ?? '-',
      isInitialized: map['isInitialized'] ?? false,
      name: map['name'] ?? '-',
      port: map['port']?.toInt() ?? 0,
      mac: map['mac'] ?? '-',
      iPv4: map['iPv4'] ?? '-',
      iPv6: map['iPv6'] ?? '-',
      buildingId: map['buildingId']?.toInt() ?? 0,
      buildingName: map['buildingName'] ?? '-',
      readingsInterval: map['readingsInterval']?.toInt() ?? 0,
      communicationOptions: map['communicationOptions'] ?? '-',
      connectionType: map['connectionType']?.toInt() ?? 0,
      connectionTypeName:
          (map['connectionType']?.toInt() ?? 0) == 0 ? 'wifi' : 'Lan',
      iP4Server: map['iP4Server'] ?? '-',
      withInitialization: map['WithInitialization'] ?? false,
    );
  }
}
