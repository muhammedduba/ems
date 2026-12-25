import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

getScreenSize(BuildContext ctx) {
  ScreenUtil.init(
    ctx,
    /*BoxConstraints(
        maxWidth: MediaQuery.of(ctx).size.width,
        maxHeight: MediaQuery.of(ctx).size.height),*/
    designSize: Responsive.isMobile(ctx)
        ? const Size(360, 640)
        : Responsive.isTablet(ctx)
            ? const Size(900, 640)
            : const Size(1100, 800),

    minTextAdapt: true,
    //orientation: Orientation.portrait
  );
}
