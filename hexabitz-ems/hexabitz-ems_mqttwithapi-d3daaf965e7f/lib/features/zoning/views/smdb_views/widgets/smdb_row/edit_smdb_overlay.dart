import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning/views/smdb_views/widgets/smdb_row/smdb_row.dart';
import 'package:material_ui/material_ui.dart';

void showEditSMDBRowOverlay(BuildContext ctx, MDBsModel mdbs, SMDBModel smdb) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_smdb.tr(),
    width: 500,
    builder: (context) => SMDBRow(
                  hight: getRowHeight(
                          numberOfTextField: 1,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  mdbsList: mdbs,
                  isEdit: true,
                  smdb: smdb,
                ),
  );
}
