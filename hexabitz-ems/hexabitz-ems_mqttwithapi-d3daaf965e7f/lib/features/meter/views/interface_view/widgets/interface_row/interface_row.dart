import 'package:ems/core/design/ems_form.dart';
import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/bloc/interface_bloc/interface_bloc.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InterfaceRow extends StatefulWidget {
  InterfaceRow(
      {required this.hight,
      required this.viewContext,
      required this.buildingsList,
      this.isEdit = false,
      this.interface});
  final double hight;
  final BuildContext viewContext;
  final BuildingsModel buildingsList;
  final bool isEdit;
  InterfaceModel? interface;
  @override
  State<InterfaceRow> createState() => _InterfaceRowState();
}

class _InterfaceRowState extends State<InterfaceRow> {
  final _formKey = GlobalKey<FormState>();
  Map<int, String> communicationOptions = {0: '8E1', 1: '8O1', 2: '8N2'};
  Map<int, String> connectionTypes = {0: StringsManager.wifi.tr(), 1: StringsManager.lan.tr()};

  bool withInitialization = false;
  String buildingName = '';
  String communicationOptionsName = '';
  String connectionTypeName = '';
  String ipv4Name = '';

  late int startBuildingIndex;
  late int startcommunicationOptionsIndex;
  late int startconnectionTypeIndex;

  late TextEditingController _interfaceNameController;
  late TextEditingController _interfaceSerialNumberController;
  late TextEditingController _interfaceMacController;
  late TextEditingController _interfacePortController;
  late TextEditingController _interfaceServerIPController;
  late TextEditingController _interfaceWiFiSSIDController;
  late TextEditingController _interfaceWiFiPasswordController;
  late TextEditingController _interfaceIPv6Controller;
  late TextEditingController _interfaceReadingsIntervalController;

  Map<int, String> buildings = <int, String>{};
  List<String> buildingIpv4List = [];
  StreamController<int> stream = StreamController.broadcast();
  bool gettingData = false;

  Future<void> getInterfaceData() async {
    gettingData = true;
    await StorageService().read('Interface_server_ip').then((value) {
      if (value == null) {
        _interfaceServerIPController.text = '192.168.1.100';
      } else {
        _interfaceServerIPController.text = value;
      }
    });
    await StorageService().read('Interface_network_ssid').then((value) {
      if (value == null) {
      } else {
        _interfaceWiFiSSIDController.text = value;
      }
    });
    await StorageService().read('Interface_network_password').then((value) {
      if (value == null) {
      } else {
        _interfaceWiFiPasswordController.text = value;
      }
    });
    setState(() {
      gettingData = false;
    });
  }

  void setInterfaceData() {
    if (_formKey.currentState!.validate()) {
      if (buildingName != StringsManager.non.tr()) {
        var interfaceName = _interfaceNameController.text;
        var interfaceSerialNumber = _interfaceSerialNumberController.text;
        var interfaceMac = _interfaceMacController.text;
        var interfacePort = _interfacePortController.text;
        var interfaceIPv6 = _interfaceIPv6Controller.text.isEmpty
            ? null
            : _interfaceIPv6Controller.text;
        var ssid = _interfaceWiFiSSIDController.text.isEmpty
            ? ''
            : _interfaceWiFiSSIDController.text;
        var networkPassword = _interfaceWiFiPasswordController.text.isEmpty
            ? ''
            : _interfaceWiFiPasswordController.text;
        var interfaceServerIp = _interfaceServerIPController.text;
        var interfaceReadingsInterval =
            _interfaceReadingsIntervalController.text;
        var interfaceCommunicationOptions = communicationOptionsName;

        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingName);

        var connectionTypeId = connectionTypes.keys.firstWhere(
            (element) => connectionTypes[element] == connectionTypeName);

        var interfaceModel = InterfaceModel(
          id: widget.isEdit ? widget.interface!.id : 0,
          name: interfaceName,
          sn: int.parse(interfaceSerialNumber),
          interfacePassword: '',
          isInitialized: false,
          mac: interfaceMac,
          port: int.parse(interfacePort),
          iPv4: ipv4Name,
          iPv6: interfaceIPv6,
          buildingId: buildingId,
          buildingName: buildingName,
          readingsInterval: int.parse(interfaceReadingsInterval),
          communicationOptions: interfaceCommunicationOptions,
          connectionType: connectionTypeId,
          connectionTypeName: '',
          iP4Server: interfaceServerIp,
          withInitialization: withInitialization,
          networkName: ssid,
          networkPassword: networkPassword,
        );

        BlocProvider.of<InterfaceBloc>(widget.viewContext)
            .add(SetInterfaceData(interfaceModel: interfaceModel));
        if (withInitialization) {
          StorageService()
              .write('Interface_server_ip', _interfaceServerIPController.text);
          if (connectionTypeId == 0) {
            StorageService()
                .write('Interface_network_ssid', _interfaceWiFiSSIDController);
            StorageService().write(
                'Interface_network_password', _interfaceWiFiPasswordController);
          }
        }
      } else {
        showMessage(StringsManager.building_with_non_value_can_not_be_added_please_add_a_building_first.tr());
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

    var buildingIndex = buildings.values.toList().indexOf(buildingName);
    buildingIpv4List = [];
    var ipsLength =
        widget.buildingsList.result?[buildingIndex].validIps!.length ?? 0;
    while (ipsLength != buildingIpv4List.length) {
      if (ipsLength < buildingIpv4List.length) {
        buildingIpv4List.removeLast();
      } else {
        buildingIpv4List.add('0');
      }
    }
    buildingIpv4List.setAll(
        0,
        widget.buildingsList.result?[buildingIndex].validIps ??
            ["11111", "22222"]);
    ipv4Name = buildingIpv4List.elementAt(0);
    stream.add(2);
    setState(() {});
  }

  void onchangeCommunicationOptionsDropdown(String val) {
    communicationOptionsName = val;
  }

  void onchangeConnectionTypeDropdown(String val) {
    setState(() {
      connectionTypeName = val;
    });
  }

  void onchangeIpv4Dropdown(String val) {
    ipv4Name = val;
  }

  @override
  void initState() {
    super.initState();
    getInterfaceData();
    _interfaceNameController = TextEditingController();
    _interfaceSerialNumberController = TextEditingController();
    _interfaceMacController = TextEditingController();
    _interfacePortController = TextEditingController();
    _interfaceWiFiSSIDController = TextEditingController();
    _interfaceWiFiPasswordController = TextEditingController();
    _interfaceServerIPController = TextEditingController();
    _interfaceIPv6Controller = TextEditingController();
    _interfaceReadingsIntervalController = TextEditingController();

    _interfaceNameController.text = widget.isEdit ? widget.interface!.name : '';
    _interfaceSerialNumberController.text =
        widget.isEdit ? widget.interface!.sn.toString() : '';
    _interfaceMacController.text = widget.isEdit ? widget.interface!.mac : '';
    _interfacePortController.text =
        widget.isEdit ? widget.interface!.port.toString() : '';
    _interfaceServerIPController.text =
        widget.isEdit ? widget.interface!.iP4Server : '';
    _interfaceIPv6Controller.text =
        (widget.isEdit ? widget.interface!.iPv6 : '') ?? '';
    _interfaceReadingsIntervalController.text =
        widget.isEdit ? widget.interface!.readingsInterval.toString() : '';

    buildings = widget.buildingsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.buildingsList.result!.map((e) => e.id).toList(),
            widget.buildingsList.result!.map((e) => e.name).toList());
    startBuildingIndex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.interface!.buildingId)
        : 0;
    buildingName = buildings.values.elementAt(startBuildingIndex);
    startBuildingIndex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.interface!.buildingId)
        : 0;

    buildingName = buildings.values.elementAt(startBuildingIndex);

    startcommunicationOptionsIndex = widget.isEdit
        ? communicationOptions.values
            .toList()
            .indexOf(widget.interface!.communicationOptions)
        : 0;
    communicationOptionsName =
        communicationOptions.values.elementAt(startcommunicationOptionsIndex);

    startconnectionTypeIndex = widget.isEdit
        ? connectionTypes.keys
            .toList()
            .indexOf(widget.interface!.connectionType)
        : 0;
    connectionTypeName =
        connectionTypes.values.elementAt(startconnectionTypeIndex);

    buildingIpv4List =
        widget.buildingsList.result![startBuildingIndex].validIps!;
    if (widget.isEdit) {
      var tempIpList = [widget.interface!.iPv4];
      tempIpList.addAll(buildingIpv4List);
      buildingIpv4List = tempIpList;
      ipv4Name = buildingIpv4List.last;
    }
    ipv4Name = buildingIpv4List.elementAt(0);
  }

  @override
  void dispose() {
    //_interfaceNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return gettingData
        ? Center(
            child: CircularProgressIndicator(),
          )
        : EmsFormCard(child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: EmsFormCard(
                      child: SizedBox(
                        height: widget.hight,
                        child: CustomScrollView(
                          scrollDirection: Axis.vertical,
                          physics: RangeMaintainingScrollPhysics(),
                          shrinkWrap: true,
                          slivers: [
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                controller: _interfaceNameController,
                                label: StringsManager.name_with_two_dots.tr(),
                                parentContext: context,
                                validator: (value) {
                                  if (value!.isEmpty || value == '') {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowDropdown(
                                label:  StringsManager.building_name_with_two_dots.tr(),
                                items: buildings.values.toList(),
                                onSelect: onchangeBuildingNameDropdown,
                                startIndex: startBuildingIndex,
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                controller: _interfaceSerialNumberController,
                                label:  StringsManager.serial_number_two_dots.tr(),
                                parentContext: context,
                                hint: StringsManager.accepts_digits_only.tr(),
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                validator: (value) {
                                  if (value!.isEmpty || value == '') {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  if (value.length > 18) {
                                    return StringsManager.serial_number_is_too_long.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                controller: _interfacePortController,
                                label: StringsManager.port_with_two_dots.tr(),
                                parentContext: context,
                                hint: StringsManager.accepts_digits_only.tr(),
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                validator: (value) {
                                  if (value!.isEmpty || value == '') {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                controller: _interfaceMacController,
                                label: StringsManager.mac_address_with_two_dots.tr(),
                                parentContext: context,
                                validator: (value) {
                                  if (value!.isEmpty || value == '') {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowDropdown(
                                label: StringsManager.ipv4_with_two_dots.tr(),
                                items: buildingIpv4List,
                                onSelect: onchangeIpv4Dropdown,
                                stream: stream,
                                getNewItems: () {
                                  return buildingIpv4List;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                controller: _interfaceIPv6Controller,
                                label: StringsManager.ipv6_with_two_dots.tr(),
                                parentContext: context,
                                hint: StringsManager.optional.tr(),
                                validator:
                                    null /*(value) {
                          if (value!.isEmpty || value == '') {
                            return StringsManager.this_field_cannot_be_empty.tr();
                          }
                          return null;
                        }*/
                                ,
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                isEnabled: withInitialization,
                                controller: _interfaceServerIPController,
                                label: StringsManager.server_ip_with_two_dots.tr(),
                                parentContext: context,
                                validator: (value) {
                                  if ((value!.isEmpty || value == '') &&
                                      withInitialization) {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowDropdown(
                                label: StringsManager.communication_option_two_dots.tr(),
                                items: communicationOptions.values.toList(),
                                onSelect: onchangeCommunicationOptionsDropdown,
                                startIndex: startcommunicationOptionsIndex,
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                controller:
                                    _interfaceReadingsIntervalController,
                                label: StringsManager.reading_interval_with_dots.tr(),
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                hint: StringsManager.accepts_digits_only.tr(),
                                validator: (value) {
                                  if (value!.isEmpty || value == '') {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                                parentContext: context,
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowDropdown(
                                label: StringsManager.connection_type_with_two_dots.tr(),
                                items: connectionTypes.values.toList(),
                                onSelect: onchangeConnectionTypeDropdown,
                                startIndex: startconnectionTypeIndex,
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                isEnabled: connectionTypeName == StringsManager.wifi.tr() &&
                                    withInitialization,
                                controller: _interfaceWiFiSSIDController,
                                label: StringsManager.wifi_ssid_with_two_dots.tr(),
                                parentContext: context,
                                validator: (value) {
                                  if ((value!.isEmpty || value == '') &&
                                      (connectionTypeName == StringsManager.wifi.tr() &&
                                          withInitialization)) {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: RowTextfield(
                                isEnabled: connectionTypeName == StringsManager.wifi.tr() &&
                                    withInitialization,
                                controller: _interfaceWiFiPasswordController,
                                label: StringsManager.wifi_password_with_two_dots.tr(),
                                parentContext: context,
                                validator: (value) {
                                  if ((value!.isEmpty || value == '') &&
                                      (connectionTypeName == StringsManager.wifi.tr() &&
                                          withInitialization)) {
                                    return StringsManager.this_field_cannot_be_empty.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: const Divider()),
                            SliverToBoxAdapter(
                              child: CheckboxListTile(
                                  title:  Text(
                                    StringsManager.with_initialization_with_two_dots.tr(),
                                    style: TextStyle(
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  value: withInitialization,
                                  onChanged: (value) {
                                    setState(() {
                                      withInitialization = value!;
                                    });
                                  }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    child: BlocListener(
                      bloc: BlocProvider.of<InterfaceBloc>(widget.viewContext),
                      listener: (context, InterfaceState state) {
                        if (state is InterfaceLoaded &&
                            state.rebuildNUmber == 1) {
                          Navigator.pop(context);
                        }
                      },
                      child: BlocBuilder(
                        bloc:
                            BlocProvider.of<InterfaceBloc>(widget.viewContext),
                        builder: (context, state) {
                          if (state is InterfaceLoading) {
                            return Center(
                              child: CircularProgressIndicator(),
                            );
                          } else if (state is InterfaceLoadError) {
                            return SizedBox(
                              width: double.infinity,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 12, bottom: 12),
                                child: Flex(
                                  direction: Responsive.isMobile(context)
                                      ? Axis.vertical
                                      : Axis.horizontal,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 200,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 5),
                                        child: AutoSizeText(
                                          _interfaceNameController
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
                                            addFunction: setInterfaceData)),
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
                                    addFunction: setInterfaceData),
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
