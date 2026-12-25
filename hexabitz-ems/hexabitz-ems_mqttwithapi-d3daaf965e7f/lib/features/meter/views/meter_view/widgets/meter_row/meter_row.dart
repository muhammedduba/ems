import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/ui_helpers/platform.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/bloc/meter_bloc/meter_bloc.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/views/meter_view/widgets/meter_row/meter_row_lablel.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

class MeterRow extends StatefulWidget {
  const MeterRow(
      {required this.hight,
      required this.viewContext,
      required this.apartmentsList,
      required this.metersList,
      required this.notParentMetersList,
      required this.buildingsList,
      required this.commonLocationsList,
      required this.tagsList,
      required this.dBsList,
      required this.parameterGroupsList,
      required this.interfacesList,
      required this.meterTypesList,
      this.isEdit = false,
      this.meter = const MeterModel(
          id: 0,
          name: '_',
          serialNumber: 0,
          registrationDate: '',
          outOfServiceDate: '',
          modBusAddress: 0,
          buildingId: 0,
          buildingName: '',
          apartmentId: 0,
          apartmentName: '',
          commonLocationId: 0,
          commonLocationName: '',
          tagId: 0,
          tagName: '',
          dbId: 0,
          dbName: '',
          parameterGroupId: 0,
          parameterGroupName: '',
          emsInterfaceId: 0,
          emsInterfaceName: '',
          meterTypeId: 0,
          meterTypeName: '')});

  final MetersModel metersList;
  final MetersModel notParentMetersList;
  final BuildingsModel buildingsList;
  final CommonLocationsModel commonLocationsList;
  final ApartmentsModel apartmentsList;
  final TagsModel tagsList;
  final DBsModel dBsList;
  final ParameterGroupsModel parameterGroupsList;
  final InterfacesModel interfacesList;
  final MeterTypesModel meterTypesList;
  final double hight;
  final BuildContext viewContext;
  final bool isEdit;
  final MeterModel meter;
  @override
  State<MeterRow> createState() => _MeterRowState();
}

class _MeterRowState extends State<MeterRow> {
  final _formKey = GlobalKey<FormState>();
  StreamController<int> stream = StreamController.broadcast();
  List<String> filteredPGList = [];

  String tagName = '';
  String buildingName = '';
  String apartmentName = '';
  String commonLocationName = '';
  String parameterGroupName = '';
  String dBName = '';
  String parentMeterName = '';
  String interfaceName = '';
  String meterTypeName = '';
  String meterLocationName = StringsManager.apartment.tr();

  late int startTagIndex;
  late int startBuildingIndex;
  late int startApartmentIndex;
  late int startCommonLocationIndex;
  late int startParameterGroupIndex;
  late int startDBIndex;
  late int startInterfaceIndex;
  late int startMeterTypeIndex;

  Map<int, String> tags = <int, String>{};
  Map<int, String> buildings = <int, String>{};
  Map<int, String> apartments = <int, String>{};
  Map<int, String> commonLocations = <int, String>{};
  Map<int, String> parameterGroups = <int, String>{};
  Map<int, String> dBs = <int, String>{};
  Map<int, String> parentMeters = <int, String>{};
  Map<int, String> interfaces = <int, String>{};
  Map<int, String> meterTypes = <int, String>{};

  late TextEditingController _meterNameController;
  late TextEditingController _meterserialNumberController;
  late TextEditingController _meterModBusAddressController;

  late bool allowDbSelection;
  late bool showParentAllert;

  void addMeter() {
    var meterName = _meterNameController.text;
    var meterSerialNumber = int.parse(_meterserialNumberController.text);
    var meterModBusAddress = int.parse(_meterModBusAddressController.text);

    var buildingId = buildings.keys
        .firstWhere((element) => buildings[element] == buildingName);
    var tagId = tags.keys.firstWhere((element) => tags[element] == tagName);
    var parameterGroupId = parameterGroups.keys.firstWhere(
        (element) => parameterGroups[element] == parameterGroupName);
    var dbId = dBs.keys.firstWhere((element) => dBs[element] == dBName);
    var apartmentId = apartments.keys
        .firstWhere((element) => apartments[element] == apartmentName);
    var commonLocationId = commonLocations.keys.firstWhere(
        (element) => commonLocations[element] == commonLocationName);
    var interfaceId = interfaces.keys
        .firstWhere((element) => interfaces[element] == interfaceName);
    var parentmeterId = parentMeters.keys
        .firstWhere((element) => parentMeters[element] == parentMeterName);

    var meterModel = MeterModel(
      id: widget.isEdit ? widget.meter.id : 0,
      parentMeterId: showParentAllert ? parentmeterId : null,
      name: meterName,
      serialNumber: meterSerialNumber,
      registrationDate: widget.isEdit
          ? widget.meter.registrationDate
          : DateTime.now().toString(),
      outOfServiceDate: widget.isEdit
          ? widget.meter.outOfServiceDate
          : DateTime.now().toString(),
      modBusAddress: meterModBusAddress,
      buildingId: 0, //buildingId,
      buildingName: '', //buildingName,
      tagId: tagId,
      tagName: tagName,
      dbId: allowDbSelection ? dbId : 0,
      dbName: allowDbSelection ? dBName : '',
      parameterGroupId: parameterGroupId,
      parameterGroupName: parameterGroupName,
      apartmentId:
          meterLocationName != StringsManager.apartment.tr() ? 0 : apartmentId,
      apartmentName: (apartmentName == StringsManager.non.tr() ||
              meterLocationName != StringsManager.apartment.tr())
          ? null
          : apartmentName,
      commonLocationId: meterLocationName != StringsManager.common_location.tr()
          ? 0
          : commonLocationId,
      commonLocationName: (commonLocationName == StringsManager.non.tr() ||
              meterLocationName != StringsManager.common_location.tr())
          ? null
          : commonLocationName,
      emsInterfaceId: interfaceId,
      emsInterfaceName: interfaceName,
      meterTypeId: 0, //meterTypeId,
      meterTypeName: '',
    ); //meterTypeName);
    BlocProvider.of<MeterBloc>(widget.viewContext)
        .add(SetMeterData(meterModel: meterModel));
  }

  void addMeterWithParent() async {
    if (!CurrentPlatform.isWeb()) {
      await FlutterPlatformAlert.playAlertSound();

      await FlutterPlatformAlert.showCustomAlert(
        windowTitle: StringsManager.warning.tr(),
        text:
            '${StringsManager.the_parent_meter_with_two_dots.tr()} $parentMeterName ${StringsManager.will_be_out_of_service_and_will_be_replaced_by_this_meter.tr()}',
        positiveButtonTitle: StringsManager.add_with_parent.tr(),
        negativeButtonTitle: StringsManager.cancel.tr(),
        options: FlutterPlatformAlertOption(
            additionalWindowTitleOnWindows:
                StringsManager.add_meter_with_parent.tr(),
            showAsLinksOnWindows: false),
      ).then(
        (value) {
          if (value == CustomButton.positiveButton) {
            addMeter();
          }
        },
      );
    } else {
      AwesomeDialog(
        width: 400,
        context: context,
        animType: AnimType.scale,
        dialogType: DialogType.warning,
        title: StringsManager.warning.tr(),
        desc:
            '${StringsManager.the_parent_meter_with_two_dots.tr()} $parentMeterName ${StringsManager.will_be_out_of_service_and_will_be_replaced_by_this_meter.tr()}',
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        descTextStyle: TextStyle(fontSize: 18),
        btnOkOnPress: () {
          addMeter();
        },
        btnCancelOnPress: () {},
      )..show();
    }
  }

  void setMeterData() {
    if (_formKey.currentState!.validate()) {
      if (( //buildingName != StringsManager.non.tr() &&
              tagName != StringsManager.non.tr() &&
                  parameterGroupName != StringsManager.non.tr() &&
                  dBName != StringsManager.non.tr() &&
                  //apartmentName != StringsManager.non.tr() &&
                  //commonLocationName != StringsManager.non.tr() &&
                  //meterTypeName != StringsManager.non.tr() &&
                  interfaceName != StringsManager.non.tr()) &&
          (apartmentName != StringsManager.non.tr() ||
              commonLocationName != StringsManager.non.tr())) {
        if (parentMeterName != StringsManager.non.tr()) {
          addMeterWithParent();
        } else {
          addMeter();
        }
      } else {
        ScaffoldMessenger.of(context).removeCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          duration: Duration(milliseconds: 2000),
          content: Text(
              StringsManager.the_fields_with_non_value_can_not_be_added.tr()),
        ));
      }
    }
  }

  void onchangeTagNameDropdown(String val) {
    tagName = val;
  }

  void onchangeBuildingNameDropdown(String val) {
    buildingName = val;
  }

  void onchangeApartmentNameDropdown(String val) {
    apartmentName = val;
  }

  void onchangeCommonLocationNameDropdown(String val) {
    commonLocationName = val;
  }

  void onchangeDbNameDropdown(String val) {
    dBName = val;
  }

  void onchangeMeterLocationDropdown(String val) {
    setState(() {
      meterLocationName = val;
    });
  }

  void onchangeParameterGroupNameDropdown(String val) {
    parameterGroupName = val;
    var parameterGroupId = parameterGroups.keys
        .firstWhere((element) => parameterGroups[element] == val);
    ParameterGroupModel currentPG = widget.parameterGroupsList.result!
        .firstWhere((element) => element.id == parameterGroupId);
    if (currentPG.meterTypeName == StringsManager.gas.tr() ||
        currentPG.meterTypeName == StringsManager.water.tr()) {
      setState(() {
        allowDbSelection = false;
      });
    } else {
      setState(() {
        allowDbSelection = true;
      });
    }
  }

  void onchangeInterfaceNameDropdown(String val) {
    interfaceName = val;
  }

  void onchangeParentMeterNameDropdown(String val) {
    parentMeterName = val;
    val != StringsManager.non.tr() ? showParentAllert = true : false;
  }

  void onchangeMeterTypeNameDropdown(String val) {
    meterTypeName = val;
    filteredPGList.clear();
    List<ParameterGroupModel> tempPG = widget.parameterGroupsList.result!;
    for (var i = 0; i < tempPG.length; i++) {
      if (tempPG[i].meterTypeName == val) {
        filteredPGList.add(tempPG[i].name);
      }
    }
    parameterGroupName = filteredPGList.elementAt(0);
    stream.add(2);
    if (meterTypeName == 'Gas' || meterTypeName == 'Water') {
      setState(() {
        allowDbSelection = false;
      });
    } else {
      setState(() {
        allowDbSelection = true;
      });
    }
  }

  // Widget meterLocationWidget() {
  //   return meterLocationName == 'Apartment'
  //       ? RowDropdown(
  //           label: 'Apartment Name:',
  //           items: apartments.values.toList(),
  //           onSelect: onchangeApartmentNameDropdown,
  //           startIndex: startApartmentIndex,
  //         )
  //       : RowDropdown(
  //           label: 'Common Location Name:',
  //           items: commonLocations.values.toList(),
  //           onSelect: onchangeCommonLocationNameDropdown,
  //           startIndex: startCommonLocationIndex,
  //         );
  // }

  @override
  void initState() {
    super.initState();
    showParentAllert = false;

    _meterNameController = TextEditingController();
    _meterserialNumberController = TextEditingController();
    _meterModBusAddressController = TextEditingController();

    _meterNameController.text = widget.isEdit ? widget.meter.name : '';
    _meterserialNumberController.text =
        widget.isEdit ? widget.meter.serialNumber.toString() : '';
    _meterModBusAddressController.text =
        widget.isEdit ? widget.meter.modBusAddress.toString() : '';

    tags = widget.tagsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(widget.tagsList.result!.map((e) => e.id).toList(),
            widget.tagsList.result!.map((e) => e.name).toList());
    startTagIndex =
        widget.isEdit ? tags.keys.toList().indexOf(widget.meter.tagId) : 0;
    tagName = tags.values.elementAt(startTagIndex);

    buildings = widget.buildingsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.buildingsList.result!.map((e) => e.id).toList(),
            widget.buildingsList.result!.map((e) => e.name).toList());
    startBuildingIndex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.meter.buildingId!)
        : 0;
    buildingName = buildings.values.elementAt(startBuildingIndex);

    apartments = widget.apartmentsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.apartmentsList.result!.map((e) => e.id).toList(),
            widget.apartmentsList.result!.map((e) => e.name).toList());
    startApartmentIndex = widget.isEdit
        ? apartments.keys
            .toList()
            .indexOf(widget.meter.apartmentId ?? apartments.keys.elementAt(0))
        : 0;
    apartmentName = apartments.values.elementAt(startApartmentIndex);

    commonLocations = widget.commonLocationsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.commonLocationsList.result!.map((e) => e.id).toList(),
            widget.commonLocationsList.result!.map((e) => e.name).toList());

    startCommonLocationIndex = widget.isEdit
        ? commonLocations.keys.toList().indexOf(
            widget.meter.commonLocationId ?? commonLocations.keys.elementAt(0))
        : 0;
    commonLocationName =
        commonLocations.values.elementAt(startCommonLocationIndex);

    dBs = widget.dBsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(widget.dBsList.result!.map((e) => e.id).toList(),
            widget.dBsList.result!.map((e) => e.name).toList());
    startDBIndex =
        widget.isEdit ? dBs.keys.toList().indexOf(widget.meter.dbId) : 0;
    dBName = dBs.values.elementAt(startDBIndex);

    var tempParentMeters = widget.notParentMetersList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.notParentMetersList.result!.map((e) => e.id).toList(),
            widget.notParentMetersList.result!.map((e) => e.name).toList());
    parentMeters = {0: StringsManager.non.tr()};
    parentMeters.addAll(tempParentMeters);
    parentMeterName = parentMeters.values.elementAt(0);

    parameterGroups = widget.parameterGroupsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.parameterGroupsList.result!.map((e) => e.id).toList(),
            widget.parameterGroupsList.result!.map((e) => e.name).toList());

    interfaces = widget.interfacesList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.interfacesList.result!.map((e) => e.id).toList(),
            widget.interfacesList.result!.map((e) => e.name).toList());
    startInterfaceIndex = widget.isEdit
        ? interfaces.keys.toList().indexOf(widget.meter.emsInterfaceId)
        : 0;
    interfaceName = interfaces.values.elementAt(startInterfaceIndex);

    meterTypes = widget.meterTypesList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.meterTypesList.result!.map((e) => e.id).toList(),
            widget.meterTypesList.result!.map((e) => e.name).toList());
    startMeterTypeIndex = widget.isEdit
        ? meterTypes.keys.toList().indexOf(widget.meter.meterTypeId!)
        : 0;
    meterTypeName = meterTypes.values.elementAt(startMeterTypeIndex);

    filteredPGList.clear();
    List<ParameterGroupModel> tempPG = widget.parameterGroupsList.result!;
    for (var i = 0; i < tempPG.length; i++) {
      if (tempPG[i].meterTypeName == meterTypeName) {
        filteredPGList.add(tempPG[i].name);
      }
    }
    startParameterGroupIndex = widget.isEdit
        ? filteredPGList.indexOf(widget.meter.parameterGroupName)
        : 0;
    parameterGroupName = filteredPGList.elementAt(startParameterGroupIndex);
    if (widget.parameterGroupsList.result![startParameterGroupIndex]
                .meterTypeName ==
            StringsManager.gas.tr() ||
        widget.parameterGroupsList.result![startParameterGroupIndex]
                .meterTypeName ==
            StringsManager.water.tr()) {
      setState(() {
        allowDbSelection = false;
      });
    } else {
      setState(() {
        allowDbSelection = true;
      });
    }
  }

  @override
  void dispose() {
    // _meterNameController.dispose();
    // _meterserialNumberController.dispose();
    // _meterModBusAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.always,
                child: Card(
                  child: SizedBox(
                    height: widget.hight,
                    child: CustomScrollView(
                      shrinkWrap: true,
                      slivers: [
                        SliverToBoxAdapter(
                            child: MeterRowLabel(
                                label: StringsManager.location.tr())),
                        // RowDropdown(
                        //   label: 'Building Name:',
                        //   items: buildings.values.toList(),
                        //   onSelect: onchangeBuildingNameDropdown,
                        //   startIndex: startBuildingIndex,
                        // ),
                        // const Divider(),
                        // RowDropdown(
                        //   label: 'Apartment Name:',
                        //   items: apartments.values.toList(),
                        //   onSelect: onchangeApartmentNameDropdown,
                        //   startIndex: startApartmentIndex,
                        // ),
                        // const Divider(),
                        // RowDropdown(
                        //   label: 'Common Location Name:',
                        //   items: commonLocations.values.toList(),
                        //   onSelect: onchangeCommonLocationNameDropdown,
                        //   startIndex: startCommonLocationIndex,
                        // ),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            label: StringsManager.meter_location_with_two_dots
                                .tr(),
                            items: commonLocations[0] == StringsManager.non.tr()
                                ? [StringsManager.apartment.tr()]
                                : [
                                    StringsManager.apartment.tr(),
                                    StringsManager.common_location.tr()
                                  ],
                            onSelect: onchangeMeterLocationDropdown,
                            startIndex: 0,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            disable: meterLocationName !=
                                StringsManager.apartment.tr(),
                            label: StringsManager.apartment_name_with_two_dots
                                .tr(),
                            items: apartments.values.toList(),
                            onSelect: onchangeApartmentNameDropdown,
                            startIndex: startApartmentIndex,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            disable: meterLocationName !=
                                StringsManager.common_location.tr(),
                            label: StringsManager
                                .common_location_name_with_two_dots
                                .tr(),
                            items: commonLocations.values.toList(),
                            onSelect: onchangeCommonLocationNameDropdown,
                            startIndex: startCommonLocationIndex,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        //if (allowDbSelection)
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            label: StringsManager.db_name_with_two_dots.tr(),
                            items: dBs.values.toList(),
                            onSelect: onchangeDbNameDropdown,
                            startIndex: startDBIndex,
                            disable: !allowDbSelection,
                          ),
                        ),

                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                            child: MeterRowLabel(
                                label: StringsManager.meta_data.tr())),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            disable: widget.isEdit,
                            label:
                                StringsManager.parent_meter_with_two_dots.tr(),
                            items: parentMeters.values.toList(),
                            onSelect: onchangeParentMeterNameDropdown,
                            startIndex: 0,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                            child: MeterRowLabel(
                                label: StringsManager.meter_data.tr())),
                        SliverToBoxAdapter(
                          child: RowTextfield(
                            controller: _meterNameController,
                            label: StringsManager.name_with_two_dots.tr(),
                            parentContext: context,
                            validator: (value) {
                              if (value!.isEmpty || value == '') {
                                return StringsManager.this_field_cannot_be_empty
                                    .tr();
                              }
                              return null;
                            },
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowTextfield(
                            controller: _meterserialNumberController,
                            label: StringsManager.serial_number_two_dots.tr(),
                            parentContext: context,
                            hint: StringsManager.accepts_digits_only.tr(),
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            validator: (value) {
                              if (value!.isEmpty || value == '') {
                                return StringsManager.this_field_cannot_be_empty
                                    .tr();
                              }
                              if (value.length > 9) {
                                return StringsManager.serial_number_is_too_long
                                    .tr();
                              }
                              return null;
                            },
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowTextfield(
                            controller: _meterModBusAddressController,
                            label: StringsManager.modbus_address_with_two_dots
                                .tr(),
                            parentContext: context,
                            hint: StringsManager.accepts_digits_only.tr(),
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            validator: (value) {
                              if (value!.isEmpty || value == '') {
                                return StringsManager.this_field_cannot_be_empty
                                    .tr();
                              }
                              return null;
                            },
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            label: StringsManager.tag_name_with_two_dots.tr(),
                            items: tags.values.toList(),
                            onSelect: onchangeTagNameDropdown,
                            startIndex: startTagIndex,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            label: StringsManager.meter_type_name_with_two_dots
                                .tr(),
                            items: meterTypes.values.toList(),
                            onSelect: onchangeMeterTypeNameDropdown,
                            startIndex: startMeterTypeIndex,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            stream: stream,
                            label: StringsManager
                                .parameter_group_name_with_two_dots
                                .tr(),
                            items:
                                filteredPGList, //parameterGroups.values.toList(),
                            onSelect: onchangeParameterGroupNameDropdown,
                            startIndex: startParameterGroupIndex,
                          ),
                        ),
                        SliverToBoxAdapter(child: const Divider()),
                        SliverToBoxAdapter(
                          child: RowDropdown(
                            label: StringsManager.interface_name_with_two_dots
                                .tr(),
                            items: interfaces.values.toList(),
                            onSelect: onchangeInterfaceNameDropdown,
                            startIndex: startInterfaceIndex,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                child: BlocListener(
                  bloc: BlocProvider.of<MeterBloc>(widget.viewContext),
                  listener: (context, MeterState state) {
                    if (state is MeterLoaded && state.rebuildNUmber == 1) {
                      Navigator.pop(context);
                    }
                  },
                  child: BlocBuilder(
                    bloc: BlocProvider.of<MeterBloc>(widget.viewContext),
                    builder: (context, state) {
                      if (state is MeterLoading) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (state is MeterLoadError) {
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
                                      _meterNameController.text.isNotEmpty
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
                                        addFunction: setMeterData)),
                              ],
                            ),
                          ),
                        );
                      } else {
                        return SizedBox(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: 5, top: 12, bottom: 12),
                            child: RowButtomWidget(addFunction: setMeterData),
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
