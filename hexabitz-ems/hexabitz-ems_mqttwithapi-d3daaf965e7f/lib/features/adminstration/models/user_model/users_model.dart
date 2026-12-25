import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import 'package:ems/core/shared_widgets/models/entryRow.dart';

class UsersModel {
  List<UserModel>? result = [];
  UsersModel({this.result});
  UsersModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(UserModel.fromJson(v));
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

class UserModel {
  const UserModel({
    required this.id,
    required this.userName,
    required this.role,
    required this.roleName,
    required this.password,
    required this.firstName,
    required this.lastName,
    this.buildingId,
    this.buildingName,
    this.apartmentId,
    this.apartmentName,
  });

  final int id;
  final String userName;
  final int role;
  final String roleName;
  final String password;
  final String firstName;
  final String lastName;
  final int? buildingId;
  final String? buildingName;
  final int? apartmentId;
  final String? apartmentName;

  /*  static final List<UserModel> userDummyData = [
    UserModel(1, 'userName1', 2, 'password', 'firstName', 'lastName', 1,
        'buildingName', null, null),
    UserModel(2, 'userName2', 1, 'password', 'firstName', 'lastName', null,
        null, 1, 'apartment name')
  ];*/
  static final List<String> userColumns = [
    //'Id',
    StringsManager.username.tr(),
    // 'Password',
    StringsManager.first_name.tr(),
    StringsManager.last_name.tr(),
    StringsManager.role.tr(),
    // 'Building Id',
    StringsManager.building_name.tr(),
    //   'Building Id',
    StringsManager.apartment_name.tr(),
  ];
  static final List<RowEntry> rowEntry = [
    RowEntry(columnName: 'User Name', isDropdown: false),
    RowEntry(columnName: 'Password', isDropdown: false),
    RowEntry(columnName: 'First Name', isDropdown: false),
    RowEntry(columnName: 'Last Name', isDropdown: false),
    RowEntry(columnName: 'Role Name', isDropdown: false),
    RowEntry(columnName: 'Building Name', isDropdown: true),
    RowEntry(columnName: 'apartment Name', isDropdown: true),
  ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'User Name', value: userName),
        //DataGridCell(columnName: 'Password', value: password),
        DataGridCell(columnName: 'First Name', value: firstName),
        DataGridCell(columnName: 'Last Name', value: lastName),
        DataGridCell(columnName: 'Role Name', value: roleName),
        // DataGridCell(columnName: 'Building Id', value: buildingId),
        DataGridCell(columnName: 'Building Name', value: buildingName),
        // DataGridCell(columnName: 'Apartment Id', value: apartmentId),
        DataGridCell(columnName: 'Apartment Name', value: apartmentName),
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
          child: Text(
            StringsManager.options.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),
      GridColumn(
        columnName: 'User Name',
        width: visibility[0] ? double.nan : 0.0,
        label: Container(
          padding: const EdgeInsets.all(8.0),
          alignment: Alignment.center,
          child: Text(
            StringsManager.username.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),

      /*      GridColumn(
          columnName: 'Password',
          width: visibility[3] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('Password',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
        columnName: 'First Name',
        width: visibility[1] ? double.nan : 0.0,
        label: Container(
          padding: const EdgeInsets.all(8.0),
          alignment: Alignment.center,
          child: Text(
            StringsManager.first_name.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),
      GridColumn(
        columnName: 'Last Name',
        width: visibility[2] ? double.nan : 0.0,
        label: Container(
          padding: const EdgeInsets.all(8.0),
          alignment: Alignment.center,
          child: Text(
            StringsManager.last_name.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),
      GridColumn(
        columnName: 'Role Name',
        width: visibility[3] ? double.nan : 0.0,
        label: Container(
          padding: const EdgeInsets.all(8.0),
          alignment: Alignment.center,
          child: Text(
            StringsManager.role.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),
      /*      GridColumn(
          columnName: 'Building Id',
          width: visibility[6] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('Building Id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
        columnName: 'Building Name',
        width: visibility[4] ? double.nan : 0.0,
        label: Container(
          padding: const EdgeInsets.all(8.0),
          alignment: Alignment.center,
          child: Text(
            StringsManager.building_name.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),
      /*      GridColumn(
          columnName: 'Apartment Id',
          width: visibility[8] ? double.nan : 0.0,
          label: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: const Text('Apartment Id',
                  style: const TextStyle(fontFamily: 'CAIRO', fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF3A4657))))),*/
      GridColumn(
        columnName: 'Apartment Name',
        width: visibility[5] ? double.nan : 0.0,
        label: Container(
          padding: const EdgeInsets.all(8.0),
          alignment: Alignment.center,
          child: Text(
            StringsManager.apartment_name.tr(),
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Color(0xFF3A4657),
            ),
          ),
        ),
      ),
    ];
  }

  bool checkObjectMatch(String searchWord) {
    if (userName.contains(searchWord) ||
        roleName.toString().contains(searchWord) ||
        firstName.contains(searchWord) ||
        lastName.contains(searchWord) ||
        buildingName!.contains(searchWord) ||
        apartmentName!.contains(searchWord)) {
      return true;
    }
    return false;
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': id,
      'userName': userName,
      'role': role,
      'roleName': roleName,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'buildingId': buildingId,
      'buildingName': buildingName,
      'apartmentId': apartmentId,
      'apartmentName': apartmentName,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> map) {
    return UserModel(
      id: map['userId']?.toInt() ?? 0,
      userName: map['username'] ?? '',
      role: map['role']?.toInt() ?? 0,
      roleName: map['roleName'] ?? '',
      password: map['password'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      buildingId: map['buildingId']?.toInt() ?? 0,
      buildingName: map['buildingName'] ?? '',
      apartmentId: map['apartmentId']?.toInt() ?? 0,
      apartmentName: map['apartmentName'] ?? '',
    );
  }
}
