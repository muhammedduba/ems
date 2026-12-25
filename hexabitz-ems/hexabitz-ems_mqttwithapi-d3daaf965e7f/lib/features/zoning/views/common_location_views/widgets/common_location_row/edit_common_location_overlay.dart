import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/views/common_location_views/widgets/common_location_row/common_location_row.dart';
import 'package:material_ui/material_ui.dart';

void showEditCommonLocationRowOverlay(
    BuildContext ctx, BuildingsModel buildings, CommonLocationModel cm) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_common_location.tr(),
    width: 500,
    builder: (context) => CommonLocationRow(
                  hight: getRowHeight(
                          numberOfTextField: 2,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  buildingsList: buildings,
                  isEdit: true,
                  commonLocation: cm,
                ),
  );
}
