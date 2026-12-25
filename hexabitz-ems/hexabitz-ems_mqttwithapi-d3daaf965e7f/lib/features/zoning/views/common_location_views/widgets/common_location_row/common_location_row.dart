import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/common_location_bloc/common_location_bloc.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommonLocationRow extends StatefulWidget {
  const CommonLocationRow(
      {required this.hight,
      required this.viewContext,
      required this.buildingsList,
      this.isEdit = false,
      this.commonLocation = const CommonLocationModel(
          id: 0,
          name: '_',
          buildingId: 0,
          buildingName: '_',
          description: '_')});
  final double hight;
  final BuildContext viewContext;
  final BuildingsModel buildingsList;
  final bool isEdit;
  final CommonLocationModel commonLocation;
  @override
  State<CommonLocationRow> createState() => _CommonLocationRowState();
}

class _CommonLocationRowState extends State<CommonLocationRow> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _commonLocationNameTextfieldController;
  late TextEditingController _commonLocationDescriptionTextfieldController;
  String buildingName = '';
  late int buildingsStartIndex;
  Map<int, String> buildings = <int, String>{};

  void setCommonLocationData() {
    if (_formKey.currentState!.validate()) {
      if (buildingName != StringsManager.non.tr()) {
        var commonLocationName = _commonLocationNameTextfieldController.text;
        var commonLocationDescription =
            _commonLocationDescriptionTextfieldController.text;
        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingName);
        var commonLocationModel = CommonLocationModel(
            id: widget.isEdit ? widget.commonLocation.id : 0,
            name: commonLocationName,
            buildingId: buildingId,
            buildingName: buildingName,
            description: commonLocationDescription);
        BlocProvider.of<CommonLocationBloc>(widget.viewContext).add(
            SetCommonLocationData(commonLocationModel: commonLocationModel));
      } else {
        showMessage(
            StringsManager.building_with_non_value_can_not_be_added_please_add_a_building_first.tr());
      }
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5))),
      duration: Duration(milliseconds: 2000),
      content: Text(message),
    ));
  }

  void onchangeCityNameDropdown(String val) {
    buildingName = val;
  }

  @override
  void initState() {
    super.initState();
    _commonLocationNameTextfieldController = TextEditingController();
    _commonLocationDescriptionTextfieldController = TextEditingController();
    _commonLocationNameTextfieldController.text =
        widget.isEdit ? widget.commonLocation.name : '';
    _commonLocationDescriptionTextfieldController.text =
        widget.isEdit ? widget.commonLocation.description : '';
    buildings = widget.buildingsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.buildingsList.result!.map((e) => e.id).toList(),
            widget.buildingsList.result!.map((e) => e.name).toList());
    buildingsStartIndex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.commonLocation.buildingId)
        : 0;
    buildingName = buildings.values.elementAt(buildingsStartIndex);
  }

  @override
  void dispose() {
    // _commonLocationNameTextfieldController.dispose();
    // _commonLocationDescriptionTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EmsFormCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              EmsFormCard(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.always,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        RowTextfield(
                          controller: _commonLocationNameTextfieldController,
                          label: StringsManager.name_with_two_dots.tr(),
                          parentContext: context,
                          validator: (value) {
                            if (value!.isEmpty || value == '') {
                              return StringsManager.this_field_cannot_be_empty.tr();
                            }
                            return null;
                          },
                        ),
                        const Divider(),
                        RowDropdown(
                          label: StringsManager.building_name_with_two_dots.tr(),
                          items: buildings.values.toList(),
                          onSelect: onchangeCityNameDropdown,
                          startIndex: buildingsStartIndex,
                        ),
                        const Divider(),
                        RowTextfield(
                          controller:
                              _commonLocationDescriptionTextfieldController,
                          label: StringsManager.description_with_two_dots.tr(),
                          parentContext: context,
                          validator: (value) {
                            if (value!.isEmpty || value == '') {
                              return StringsManager.this_field_cannot_be_empty.tr();
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                child: BlocListener(
                  bloc: BlocProvider.of<CommonLocationBloc>(widget.viewContext),
                  listener: (context, CommonLocationState state) {
                    if (state is CommonLocationLoaded &&
                        state.rebuildNUmber == 1) {
                      Navigator.pop(context);
                    }
                  },
                  child: BlocBuilder(
                    bloc:
                        BlocProvider.of<CommonLocationBloc>(widget.viewContext),
                    builder: (context, state) {
                      if (state is CommonLocationLoading) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (state is CommonLocationLoadError) {
                        return SizedBox(
                          width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12, bottom: 12),
                            child: Flex(
                              direction: Responsive.isMobile(context)
                                  ? Axis.vertical
                                  : Axis.horizontal,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 200,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 5),
                                    child: AutoSizeText(
                                      _commonLocationNameTextfieldController
                                              .text.isNotEmpty
                                          ? state.error.msg
                                          : '',
                                      style: TextStyle(
                                          color: Colors.red[600],
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width: 150,
                                    child: RowButtomWidget(
                                        addFunction: setCommonLocationData)),
                              ],
                            ),
                          ),
                        );
                      } else {
                        return SizedBox(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: 5, top: 12, bottom: 12),
                            child: RowButtomWidget(
                                addFunction: setCommonLocationData),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
