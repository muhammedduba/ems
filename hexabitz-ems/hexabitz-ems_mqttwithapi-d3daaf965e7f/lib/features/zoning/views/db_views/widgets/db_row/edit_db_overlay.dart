import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning/views/db_views/widgets/db_row/db_row.dart';
import 'package:material_ui/material_ui.dart';

void showEditDBRowOverlay(BuildContext ctx, SMDBsModel smdbs, DBModel db) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_db.tr(),
    width: 500,
    builder: (context) => DBRow(
                  hight: getRowHeight(
                          numberOfTextField: 1,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  smdbsList: smdbs,
                  isEdit: true,
                  db: db,
                ),
  );
}
