import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/adminstration/models/user_model/users_model.dart';
import 'package:ems/features/adminstration/views/user_view/user_row/user_row.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/strings_manager/strings_manager.dart';

void showEditUserRowOverlay(BuildContext ctx, BuildingsModel buildings,
    ApartmentsModel apartments, UserModel user) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_user.tr(),
    width: 500,
    builder: (context) => UserRow(
                  hight: getRowHeight(
                          numberOfTextField: 4,
                          numberOfDropDown: 3,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  buildingsList: buildings,
                  apartmentsList: apartments,
                  isEdit: true,
                  user: user,
                ),
  );
}
