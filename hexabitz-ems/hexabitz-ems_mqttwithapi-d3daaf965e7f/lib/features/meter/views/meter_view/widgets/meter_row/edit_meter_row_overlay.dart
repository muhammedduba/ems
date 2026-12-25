import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/core/utilities/utilities.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/views/meter_view/widgets/meter_row/meter_row.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:flutter/material.dart';

void showEditMeterRowOverlay(
    BuildContext ctx,
    MetersModel meters,
    MetersModel notParentMeters,
    BuildingsModel buildings,
    CommonLocationsModel commonLocations,
    ApartmentsModel apartments,
    TagsModel tags,
    DBsModel dBs,
    ParameterGroupsModel parameterGroups,
    InterfacesModel interfaces,
    MeterTypesModel metertypes,
    MeterModel meter) {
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
                            StringsManager.edit_meter.tr(),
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
                MeterRow(
                  hight: getRowHeight(
                          numberOfTextField: 3,
                          numberOfDropDown: 8,
                          height: MediaQuery.of(context).size.height) -
                      95,
                  viewContext: ctx,
                  metersList: meters,
                  notParentMetersList: notParentMeters,
                  buildingsList: buildings,
                  apartmentsList: apartments,
                  commonLocationsList: commonLocations,
                  dBsList: dBs,
                  tagsList: tags,
                  parameterGroupsList: parameterGroups,
                  interfacesList: interfaces,
                  meterTypesList: metertypes,
                  isEdit: true,
                  meter: meter,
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
