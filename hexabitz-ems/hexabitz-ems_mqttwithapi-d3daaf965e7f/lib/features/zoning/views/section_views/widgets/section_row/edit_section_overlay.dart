import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:ems/features/zoning/views/section_views/widgets/section_row/section_row.dart';
import 'package:material_ui/material_ui.dart';

void showEditSectionRowOverlay(
    BuildContext ctx, FloorsModel floors, SectionModel section) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_section.tr(),
    width: 500,
    builder: (context) => SectionRow(
                  hight: getRowHeight(
                          numberOfTextField: 1,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  floorsList: floors,
                  isEdit: true,
                  section: section,
                ),
  );
}
