import 'package:ems/core/design/ems_dialog.dart';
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
import 'package:material_ui/material_ui.dart';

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
  showEmsFormDialog(
    ctx,
    title: StringsManager.edit_meter.tr(),
    width: 500,
    builder: (context) => MeterRow(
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
  );
}
