import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/column_picker/column_picker.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showColumnPickerOverlay(BuildContext ctx, List<String> columns,
    Function refreshGridColumns, String visibilityListKey) async {
  getScreenSize(ctx);
  showEmsFormDialog(
    ctx,
    title: StringsManager.column_picker.tr(),
    width: 380,
    builder: (context) => ColumnPicker(
                    visibilitykey: visibilityListKey,
                    columns: columns,
                    refresh: refreshGridColumns,
                    closeOverlay: () {
                      Navigator.pop(context);
                    }),
  );
}
