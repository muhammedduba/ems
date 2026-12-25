import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/dashboard/views/widgets/change_password/change_password_widget.dart';
import 'package:ems/features/dashboard/views/widgets/change_user_credentials/change_credentials_widget.dart';
import 'package:ems/features/meter/views/interface_view/widgets/interface_row/interface_row.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:material_ui/material_ui.dart';

void showCredentialsOverlay(BuildContext ctx) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.change_user_credentials.tr(),
    width: 500,
    builder: (context) => ChangeCredentialsWidget(
                  hight: getRowHeight(
                          numberOfTextField: 3,
                          numberOfDropDown: 0,
                          height: MediaQuery.of(context).size.height) -
                      110,
                ),
  );
}
