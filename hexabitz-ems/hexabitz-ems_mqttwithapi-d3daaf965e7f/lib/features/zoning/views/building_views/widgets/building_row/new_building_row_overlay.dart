import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/views/building_views/widgets/building_row/building_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showBuldingRowOverlay(BuildContext ctx, CitiesModel cities) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.new_building.tr(),
    width: 560,
    builder: (context) => BuildingRow(
                  hight: getRowHeight(
                          numberOfTextField: 3,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  citiesList: cities,
                ),
  );
}
