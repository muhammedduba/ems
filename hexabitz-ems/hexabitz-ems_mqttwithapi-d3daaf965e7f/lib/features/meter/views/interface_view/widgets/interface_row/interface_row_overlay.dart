import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/meter/views/interface_view/widgets/interface_row/interface_row.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

void showInterfaceRowOverlay(BuildContext ctx, BuildingsModel buildings) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.new_interface.tr(),
    width: 500,
    builder: (context) => InterfaceRow(
                  hight: getRowHeight(
                          numberOfTextField: 7,
                          numberOfDropDown: 4,
                          height: MediaQuery.of(context).size.height) -
                      110,
                  viewContext: ctx,
                  buildingsList: buildings,
                ),
  );
}
