import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/models/parameter_model.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:ems/features/parameter/views/parameter_view/widgets/parameter_row/parameter_row.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';
import '../../../../../../core/utilities/utilities.dart';

void showParameterRowOverlay(BuildContext ctx, ParameterUnitsModel pu,
    ParameterGroupsModel pg, ParameterModel p) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_parameter.tr(),
    width: 500,
    builder: (context) => ParameterRow(
                  hight: getRowHeight(
                          numberOfTextField: 3,
                          numberOfDropDown: 4,
                          height: MediaQuery.of(context).size.height) -
                      55,
                  viewContext: ctx,
                  parameterGropsList: pg,
                  parameterUnitsList: pu,
                  isEdit: true,
                  parameter: p,
                ),
  );
}
