import 'package:ems/core/design/ems_dialog.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/dashboard/views/widgets/user_profile_widget.dart';
import 'package:material_ui/material_ui.dart';

void showUserProfileOverlay(
  BuildContext ctx,
) {
  getScreenSize(ctx);
  showEmsDialog(
    context: ctx,
    builder: (context) => const EmsDialogCard(
      width: 460,
      child: UserProfileWidget(),
    ),
  );
}
