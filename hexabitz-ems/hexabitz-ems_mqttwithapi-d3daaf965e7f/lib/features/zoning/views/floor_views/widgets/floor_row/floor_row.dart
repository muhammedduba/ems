import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/floor_bloc/floor_bloc.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FloorRow extends StatefulWidget {
  const FloorRow(
      {required this.hight,
      required this.viewContext,
      required this.buildingsList,
      this.isEdit = false,
      this.floor = const FloorModel(
          id: 0, name: '_', buildingId: 0, buildingName: '_')});
  final double hight;
  final BuildContext viewContext;
  final BuildingsModel buildingsList;
  final bool isEdit;
  final FloorModel floor;
  @override
  State<FloorRow> createState() => _FloorRowState();
}

class _FloorRowState extends State<FloorRow> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _floorNameTextfieldController;
  String buildingName = '';
  late int buildingsStartIndex;
  Map<int, String> buildings = <int, String>{};

  void setFloorData() {
    if (_formKey.currentState!.validate()) {
      if (buildingName != StringsManager.non.tr()) {
        var floorName = _floorNameTextfieldController.text;
        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingName);
        var floorModel = FloorModel(
          id: widget.isEdit ? widget.floor.id : 0,
          name: floorName,
          buildingId: buildingId,
          buildingName: buildingName,
        );
        BlocProvider.of<FloorBloc>(widget.viewContext)
            .add(SetFloorData(floorModel: floorModel));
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
    _floorNameTextfieldController = TextEditingController();
    _floorNameTextfieldController.text = widget.isEdit ? widget.floor.name : '';
    buildings = widget.buildingsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.buildingsList.result!.map((e) => e.id).toList(),
            widget.buildingsList.result!.map((e) => e.name).toList());
    buildingsStartIndex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.floor.buildingId)
        : 0;
    buildingName = buildings.values.elementAt(buildingsStartIndex);
  }

  @override
  void dispose() {
    // _floorNameTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EmsFormCard(child: LayoutBuilder(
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
                        controller: _floorNameTextfieldController,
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
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<FloorBloc>(widget.viewContext),
                listener: (context, FloorState state) {
                  if (state is FloorLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<FloorBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is FloorLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is FloorLoadError) {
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
                                    _floorNameTextfieldController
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
                                      addFunction: setFloorData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setFloorData),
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
    ));
  }
}
