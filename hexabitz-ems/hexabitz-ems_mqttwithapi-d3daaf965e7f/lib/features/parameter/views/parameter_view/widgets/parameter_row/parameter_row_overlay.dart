import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/models/parameter_model.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:ems/features/parameter/views/parameter_view/widgets/parameter_row/parameter_row.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';
import '../../../../../../core/utilities/utilities.dart';

void showParameterRowOverlay(BuildContext ctx, ParameterUnitsModel pu,
    ParameterGroupsModel pg, ParameterModel p) {
  getScreenSize(ctx);
  showGeneralDialog(
    barrierLabel: "Label",
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.5),
    transitionDuration: const Duration(milliseconds: 400),
    context: ctx,
    pageBuilder: (context, anim1, anim2) {
      return Material(
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.center,
          child: Container(
            width: 500,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 40,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 5, left: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                             StringsManager.edit_parameter.tr(),
                            style: TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                          IconButton(
                            splashRadius: 20.0,
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                ParameterRow(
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
              ],
            ),
            margin: const EdgeInsets.only(bottom: 0, left: 12, right: 12),
            decoration: BoxDecoration(
              color: const Color(0xfff1f1f1),
              border: Border.all(color: Colors.black54, width: 2.0),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return SlideTransition(
        position: Tween(begin: const Offset(0, -1), end: const Offset(0, 0))
            .animate(anim1),
        child: child,
      );
    },
  );
}
