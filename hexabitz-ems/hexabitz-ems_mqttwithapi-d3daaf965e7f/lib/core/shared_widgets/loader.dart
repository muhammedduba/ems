import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/animator.dart';
import 'package:flutter/material.dart';

class LoaderWidget extends StatelessWidget {
  final Color? color;
  final bool isProgress;

  const LoaderWidget({Key? key, this.color, this.isProgress = true})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    if (!isProgress) {
      return Center(
        child: Container(
          constraints:
              BoxConstraints(maxHeight: MediaQuery.of(context).size.width + 56),
          child: Flex(
            direction: Axis.vertical,
            children: [
              Flexible(
                  fit: FlexFit.tight,
                  flex: 3,
                  child: Image.asset('assets/images/loading.png')),
              Flexible(
                  fit: FlexFit.tight,
                  flex: 1,
                  child: WidgetAnimator(
                      fromTop: true,
                      fromLeft: false,
                      delay: 100,
                      child: Text(
                        StringsManager.loading_please_wait.tr(),
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .apply(color: color ?? AppColors.primaryColor),
                      ))),
            ],
          ),
        ),
      );
    } else {
      return Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor:
                AlwaysStoppedAnimation<Color>(color ?? AppColors.primaryColor),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              StringsManager.loading_please_wait.tr(),
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: color ?? AppColors.primaryColor),
            ),
          )
        ],
      ));
    }
  }
}
