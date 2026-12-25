import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/meter/views/meter_type_view/widgets/meter_type_row/meter_type_row.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

void showMeterTypeRowOverlay(BuildContext ctx) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.new_city.tr(),
    width: 500,
    builder: (context) => MeterTypeRow(
                    hight: getRowHeight(
                            numberOfTextField: 1,
                            numberOfDropDown: 0,
                            height: MediaQuery.of(context).size.height) -
                        45,
                    viewContext: ctx),
  );
}
