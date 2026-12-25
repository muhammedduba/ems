import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/views/floor_views/widgets/floor_row/floor_row.dart';
import 'package:material_ui/material_ui.dart';

void showFloorRowOverlay(BuildContext ctx, BuildingsModel buildings) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.new_floor.tr(),
    width: 500,
    builder: (context) => FloorRow(
                  hight: getRowHeight(
                          numberOfTextField: 1,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  buildingsList: buildings,
                ),
  );
}
