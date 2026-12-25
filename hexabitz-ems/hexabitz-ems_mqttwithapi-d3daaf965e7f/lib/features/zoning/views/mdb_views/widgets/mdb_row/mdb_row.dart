import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/mdb_bloc/mdb_bloc.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MDBRow extends StatefulWidget {
  const MDBRow(
      {required this.hight,
      required this.viewContext,
      required this.buildingsList,
      this.isEdit = false,
      this.mdb = const MDBModel(
          id: 0, name: '_', buildingId: 0, buildingName: '_')});
  final double hight;
  final BuildContext viewContext;
  final BuildingsModel buildingsList;
  final bool isEdit;
  final MDBModel mdb;
  @override
  State<MDBRow> createState() => _MDBRowState();
}

class _MDBRowState extends State<MDBRow> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _mdbNameTextfieldController;
  String buildingName = '';
  late int startBuildingindex;
  Map<int, String> buildings = <int, String>{};

  void setMDBData() {
    if (_formKey.currentState!.validate()) {
      if (buildingName != StringsManager.non.tr()) {
        var smdbName = _mdbNameTextfieldController.text;
        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingName);
        var mdbModel = MDBModel(
          id: widget.isEdit ? widget.mdb.id : 0,
          name: smdbName,
          buildingId: buildingId,
          buildingName: buildingName,
        );
        BlocProvider.of<MDBBloc>(widget.viewContext)
            .add(SetMDBData(mDBModel: mdbModel));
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

  void onchangeBuildingNameDropdown(String val) {
    buildingName = val;
  }

  @override
  void initState() {
    super.initState();
    _mdbNameTextfieldController = TextEditingController();
    _mdbNameTextfieldController.text = widget.isEdit ? widget.mdb.name : '';
    buildings = widget.buildingsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.buildingsList.result!.map((e) => e.id).toList(),
            widget.buildingsList.result!.map((e) => e.name).toList());
    startBuildingindex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.mdb.buildingId)
        : 0;
    buildingName = buildings.values.elementAt(startBuildingindex);
  }

  @override
  void dispose() {
    // _smdbNameTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // getScreenSize(context);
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
                        controller: _mdbNameTextfieldController,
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
                        onSelect: onchangeBuildingNameDropdown,
                        startIndex: startBuildingindex,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<MDBBloc>(widget.viewContext),
                listener: (context, MDBState state) {
                  if (state is MDBLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<MDBBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is MDBLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is MDBLoadError) {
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
                                    _mdbNameTextfieldController.text.isNotEmpty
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
                                  child:
                                      RowButtomWidget(addFunction: setMDBData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setMDBData),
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
