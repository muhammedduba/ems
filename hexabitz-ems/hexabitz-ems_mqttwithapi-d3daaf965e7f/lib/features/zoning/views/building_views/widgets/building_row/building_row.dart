import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/building_bloc/building_bloc.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildingRow extends StatefulWidget {
  const BuildingRow({
    required this.hight,
    required this.viewContext,
    required this.citiesList,
    this.isEdit = false,
    this.building = const BuildingModel(
        id: 0,
        name: '_',
        cityId: 0,
        cityName: '_',
        address: '_',
        streetAddress: '_'),
  });
  final double hight;
  final BuildContext viewContext;
  final bool isEdit;
  final BuildingModel building;
  final CitiesModel citiesList;
  @override
  State<BuildingRow> createState() => _BuildingRowState();
}

class _BuildingRowState extends State<BuildingRow> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _buildingNameTextfieldController;
  late TextEditingController _buildingAddressTextfieldController;
  late TextEditingController _buildingStreetAddressTextfieldController;
  String cityName = '';
  late int startCityIndex;
  Map<int, String> cities = <int, String>{};

  void setBuildingData() {
    if (_formKey.currentState!.validate()) {
      if (cityName != StringsManager.non.tr()) {
        var buildingName = _buildingNameTextfieldController.text;
        var buildingAddress = _buildingAddressTextfieldController.text;
        var buildingStreetAdress =
            _buildingStreetAddressTextfieldController.text;
        var cityId =
            cities.keys.firstWhere((element) => cities[element] == cityName);
        var buildingModel = BuildingModel(
            id: widget.isEdit ? widget.building.id : 0,
            name: buildingName,
            address: buildingAddress,
            cityId: cityId,
            cityName: cityName,
            streetAddress: buildingStreetAdress);
        BlocProvider.of<BuildingBloc>(widget.viewContext)
            .add(SetBuildingData(buildingModel: buildingModel));
      } else {
        showMessage(
            StringsManager.city_with_non_value_can_not_be_added_please_add_a_City_first.tr());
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
    cityName = val;
  }

  @override
  void initState() {
    super.initState();
    _buildingNameTextfieldController = TextEditingController();
    _buildingAddressTextfieldController = TextEditingController();
    _buildingStreetAddressTextfieldController = TextEditingController();
    _buildingNameTextfieldController.text =
        widget.isEdit ? widget.building.name : '';
    _buildingAddressTextfieldController.text =
        widget.isEdit ? widget.building.address : '';
    _buildingStreetAddressTextfieldController.text =
        widget.isEdit ? widget.building.streetAddress : '';
    cities = widget.citiesList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(widget.citiesList.result!.map((e) => e.id).toList(),
            widget.citiesList.result!.map((e) => e.name).toList());
    startCityIndex = widget.isEdit
        ? cities.keys.toList().indexOf(widget.building.cityId)
        : 0;
    cityName = cities.values.elementAt(startCityIndex);
  }

  @override
  void dispose() {
    //_buildingNameTextfieldController.dispose();
    // _buildingAddressTextfieldController.dispose();
    // _buildingStreetAddressTextfieldController.dispose();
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
                          controller: _buildingNameTextfieldController,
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
                          label: StringsManager.city_name_with_two_dots.tr(),
                          items: cities.values.toList(),
                          onSelect: onchangeCityNameDropdown,
                          startIndex: startCityIndex,
                        ),
                        const Divider(),
                        RowTextfield(
                          controller: _buildingAddressTextfieldController,
                          label: StringsManager.address_with_two_dots.tr(),
                          parentContext: context,
                          validator: (value) {
                            if (value!.isEmpty || value == '') {
                              return StringsManager.this_field_cannot_be_empty.tr();
                            }
                            return null;
                          },
                        ),
                        const Divider(),
                        RowTextfield(
                          controller: _buildingStreetAddressTextfieldController,
                          label:StringsManager.street_address_with_two_dots.tr() ,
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
                  bloc: BlocProvider.of<BuildingBloc>(widget.viewContext),
                  listener: (context, BuildingState state) {
                    if (state is BuildingLoaded && state.rebuildNUmber == 1) {
                      Navigator.pop(context);
                    }
                  },
                  child: BlocBuilder(
                    bloc: BlocProvider.of<BuildingBloc>(widget.viewContext),
                    builder: (context, state) {
                      if (state is BuildingLoading) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (state is BuildingLoadError) {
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
                                      _buildingNameTextfieldController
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
                                        addFunction: setBuildingData)),
                              ],
                            ),
                          ),
                        );
                      } else {
                        return SizedBox(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: 5, top: 12, bottom: 12),
                            child:
                                RowButtomWidget(addFunction: setBuildingData),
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
