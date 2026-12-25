import 'dart:convert';

import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:material_ui/material_ui.dart';

class Statics {
  static const List<MaterialColor> materialColors = <MaterialColor>[
    Colors.amber,
    Colors.lightBlue,
    Colors.lightGreen,
    Colors.teal,
    Colors.pink,
    Colors.yellow,
    Colors.red,
    Colors.purple,
    Colors.blue,
    Colors.cyan,
    Colors.indigo,
    Colors.deepOrange,
    Colors.orange,
    Colors.deepPurple,
    Colors.green,
    Colors.lime,
  ];

  static String getRoleName(name) {
    switch (name) {
      case 'User':
        return 'Users';
      case 'Interface':
        return 'Interfaces';
      case 'Meter Type':
        return 'MeterTypes';
      case 'Meter':
        return 'Meters';
      case 'Parameter Group':
        return 'ParameterGroups';
      case 'Parameter':
        return 'Parameters';
      case 'Tag':
        return 'Tags';
      case 'Apartment':
        return 'Apartments';
      case 'Building':
        return 'Buildings';
      case 'City':
        return 'Cities';
      case 'Common Location':
        return 'CommonLocations';
      case 'DB':
        return 'DBs';
      case 'Floor':
        return 'Floors';
      case 'MDB':
        return 'MDBs';
      case 'Section':
        return 'Sections';
      case 'SMDB':
        return 'SMDBs';
      case 'Reporting':
        return 'Reporting';
    }
    return '';
  }
}

class ContentRoles {
  static List<Content> content = [
    Content(
        content: 0,
        contentName: 'Users',
        canView: false,
        canAdd: false,
        canEdit: false,
        canDelete: false,
        canDownload: false),
    Content(
        content: 1,
        contentName: "Alerts",
        canView: true,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 2,
        contentName: "Apartments",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 3,
        contentName: "Buildings",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 4,
        contentName: "Cities",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 5,
        contentName: "CommonLocations",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 6,
        contentName: "Consumption",
        canView: true,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 7,
        contentName: "DBs",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 8,
        contentName: "Floors",
        canView: true,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 9,
        contentName: "MDBs",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 10,
        contentName: "Interfaces",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 11,
        contentName: "Meters",
        canView: true,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 12,
        contentName: "MeterTypes",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 13,
        contentName: "Parameters",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 14,
        contentName: "ParameterGroups",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 15,
        contentName: "ParameterUnits",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 17,
        contentName: "Sections",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 18,
        contentName: "SMDBs",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 19,
        contentName: "Tags",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 20,
        contentName: "Settings",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 21,
        contentName: "Dashboard",
        canView: true,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
    Content(
        content: 22,
        contentName: "Analysis",
        canView: false,
        canAdd: false,
        canEdit: false,
        canDownload: false,
        canDelete: false),
  ];
}
