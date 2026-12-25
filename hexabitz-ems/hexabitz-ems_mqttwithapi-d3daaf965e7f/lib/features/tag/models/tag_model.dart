import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/strings_manager/strings_manager.dart';

class TagModel {
  final int id;
  final String name;

  const TagModel({
    required this.id,
    required this.name,
  });

/*  static final List<TagModel> TagDummyData = [
    TagModel(1, 'name', 'TagTypeName', 1, 'TagGroupName', 1,
        'TagUnitName', true, 2, 1, 'displayAsName', '15161')
  ];*/
  static final List<String> tagColumns = [
    //'id',
    StringsManager.name.tr(),
  ];
  // static final List<RowEntry> rowEntry = [
  //   RowEntry(columnName: 'Name', isDropdown: false),
  // ];
  DataGridRow getDataRow() {
    return DataGridRow(
      cells: [
        DataGridCell(columnName: 'buttonColumn', value: id),
        DataGridCell(columnName: 'Name', value: name),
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

  factory TagModel.fromJson(Map<String, dynamic> map) {
    return TagModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
    );
  }
}
