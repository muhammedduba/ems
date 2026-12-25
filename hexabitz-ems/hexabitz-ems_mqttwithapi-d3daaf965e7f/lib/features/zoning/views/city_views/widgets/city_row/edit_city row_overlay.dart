import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/views/city_views/widgets/city_row/city_row.dart';
import 'package:material_ui/material_ui.dart';

void editCityRowOverlay(BuildContext ctx, CityModel city) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_city.tr(),
    width: 500,
    builder: (context) => CityRow(
                  hight: getRowHeight(
                          numberOfTextField: 1,
                          numberOfDropDown: 0,
                          height: MediaQuery.of(context).size.height) -
                      15,
                  viewContext: ctx,
                  isEdit: true,
                  city: city,
                ),
  );
}
