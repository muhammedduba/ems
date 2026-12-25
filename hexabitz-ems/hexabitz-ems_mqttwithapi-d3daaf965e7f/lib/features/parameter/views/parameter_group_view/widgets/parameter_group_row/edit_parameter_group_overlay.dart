import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/views/parameter_group_view/widgets/parameter_group_row/parameter_group_row.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

void showEditParameterGroupRowOverlay(
    BuildContext ctx, MeterTypesModel meterTypes, ParameterGroupModel pg) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_parameter_group.tr(),
    width: 500,
    builder: (context) => ParameterGroupRow(
                  hight: getRowHeight(
                          numberOfTextField: 3,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      44,
                  viewContext: ctx,
                  meterTypesList: meterTypes,
                  isEdit: true,
                  parameterGroup: pg,
                ),
  );
}
