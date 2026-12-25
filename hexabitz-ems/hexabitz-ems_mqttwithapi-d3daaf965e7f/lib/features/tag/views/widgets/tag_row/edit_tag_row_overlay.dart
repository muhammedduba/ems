import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/tag/models/tag_model.dart';
import 'package:ems/features/tag/views/widgets/tag_row/tag_row.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/strings_manager/strings_manager.dart';

void showEditTagRowOverlay(BuildContext ctx, TagModel tag) {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_tags.tr(),
    width: 500,
    builder: (context) => TagRow(
                  hight: getRowHeight(
                          numberOfTextField: 1,
                          numberOfDropDown: 0,
                          height: MediaQuery.of(context).size.height) -
                      45,
                  viewContext: ctx,
                  isEdit: true,
                  tag: tag,
                ),
  );
}
