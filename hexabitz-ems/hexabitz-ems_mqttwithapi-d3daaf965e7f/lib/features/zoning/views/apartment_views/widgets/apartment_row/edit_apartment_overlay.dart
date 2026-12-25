import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:ems/features/zoning/views/apartment_views/widgets/apartment_row/apartment_row.dart';
import 'package:material_ui/material_ui.dart';

void showEditApartmentRowOverlay(
    BuildContext ctx, SectionsModel sections, ApartmentModel apt) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_apartment.tr(),
    width: 500,
    builder: (context) => ApartmentRow(
                  hight: getRowHeight(
                          numberOfTextField: 3,
                          numberOfDropDown: 1,
                          height: MediaQuery.of(context).size.height) -
                      95,
                  viewContext: ctx,
                  sectionsList: sections,
                  isEdit: true,
                  apartment: apt,
                ),
  );
}
