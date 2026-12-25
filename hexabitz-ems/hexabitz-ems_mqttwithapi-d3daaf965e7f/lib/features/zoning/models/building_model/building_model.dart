import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../../core/strings_manager/strings_manager.dart';

class BuildingsModel {
  List<BuildingModel>? result = [];
  BuildingsModel({this.result});
  BuildingsModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(BuildingModel.fromJson(v));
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

class BuildingModel {
  const BuildingModel({
    required this.id,
    required this.name,
    required this.cityId,
    required this.cityName,
    required this.address,
    required this.streetAddress,
    this.validIps,
  });

  final int id;

  final String name;

  final int cityId;

  final String cityName;

  final String address;

  final String streetAddress;

  final List<String>? validIps;

/*  static final List<BuildingModel> buildingDummyData = [
    BuildingModel(1, 'building1', 1, 'cityName', 'address', 'streetAddress'),
    BuildingModel(2, 'building2', 1, 'cityName', 'address', 'streetAddress'),
  ];*/
  static final List<String> buildingColumns = [
    // 'id',
    StringsManager.name.tr(),
    //'City id',
    StringsManager.city_name.tr(),
    StringsManager.address.tr(),
    StringsManager.street_address.tr(),
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
        //DataGridCell(columnName: 'City id', value: cityId),
        DataGridCell(columnName: 'City Name', value: cityName),
        DataGridCell(columnName: 'Address', value: address),
        DataGridCell(columnName: 'Street Address', value: streetAddress),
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
          columnName: 'City id',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('City id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
          columnName: 'City Name',
          width: visibility[1] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.city_name.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Address',
          width: visibility[2] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.address.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
      GridColumn(
          columnName: 'Street Address',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(StringsManager.street_address.tr(),
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (name.contains(searchWord) ||
        cityName.contains(searchWord) ||
        address.contains(searchWord) ||
        streetAddress.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'cityId': cityId,
      'cityName': cityName,
      'address': address,
      'streetAdress': streetAddress,
      'validIps': validIps,
    };
  }

  factory BuildingModel.fromJson(Map<String, dynamic> map) {
    List<String> validIpsTem = [];
    if (map['validIps'] != null) {
      map['validIps'].forEach((v) {
        validIpsTem.add(v);
      });
    }
    return BuildingModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      cityId: map['cityId']?.toInt() ?? 0,
      cityName: map['cityName'] ?? '',
      address: map['address'] ?? '',
      streetAddress: map['streetAdress'] ?? '',
      validIps: validIpsTem,
    );
  }
}
