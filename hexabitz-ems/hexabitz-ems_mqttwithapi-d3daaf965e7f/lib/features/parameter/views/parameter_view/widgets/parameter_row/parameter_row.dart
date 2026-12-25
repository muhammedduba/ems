import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/parameter/blocs/parameter_bloc/parameter_bloc.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/parameter/models/parameter_model.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

class ParameterRow extends StatefulWidget {
  const ParameterRow({
    required this.hight,
    required this.viewContext,
    required this.parameterGropsList,
    required this.parameterUnitsList,
    this.isEdit = false,
    this.parameter = const ParameterModel(
      id: 0,
      name: '',
      byteOrder: '',
      multiplyValue: 0,
      isEnergy: false,
      parameterGroupId: 0,
      parameterGroupName: '',
      parameterUnitId: 0,
      parameterUnitName: '',
      parameterType: 0,
      parameterTypeName: '',
    ),
  });
  final double hight;
  final BuildContext viewContext;
  final ParameterGroupsModel parameterGropsList;
  final ParameterUnitsModel parameterUnitsList;
  final bool isEdit;
  final ParameterModel parameter;
  @override
  State<ParameterRow> createState() => _ParameterRowState();
}

class _ParameterRowState extends State<ParameterRow> {
  final _formKey = GlobalKey<FormState>();

  Map<int, String> isEnergy = {
    0: StringsManager.false_.tr(),
    1: StringsManager.true_.tr(),
  };
  Map<int, String> parameterTypes = {
    0: 'double',
    1: 'integer',
    2: 'float',
    3: 'long',
    4: 'integer16',
    5: 'integer64'
  };
  String parameterGroupName = '';
  String parameterUnitName = '';
  String parameterTypeName = '';
  String isEnergyName = '';
  late int startParameterGroupIndex;
  late int startParameterUnitIndex;
  late int startParameterTypeIndex;
  late int startIsEnergyIndex;

  late TextEditingController _parameterNameController;
  late TextEditingController _parameterByteOrderController;
  late TextEditingController _parameterMultiplyValueController;

  Map<int, String> parameterGroups = <int, String>{};
  Map<int, String> parameterUnits = <int, String>{};

  void setParameterData() {
    if (_formKey.currentState!.validate()) {
      if (parameterGroupName != StringsManager.non.tr() && parameterUnitName != StringsManager.non.tr()) {
        var parameterName = _parameterNameController.text;
        var parameterByteOrder = _parameterByteOrderController.text;
        var parameterMultiplyValue = _parameterMultiplyValueController.text;

        var parameterGroupId = parameterGroups.keys.firstWhere(
            (element) => parameterGroups[element] == parameterGroupName);

        var parameterUnitId = parameterUnits.keys.firstWhere(
            (element) => parameterUnits[element] == parameterUnitName);

        var parameterTypeId = parameterTypes.keys.firstWhere(
            (element) => parameterTypes[element] == parameterTypeName);

        var parameterModel = ParameterModel(
          id: widget.isEdit ? widget.parameter.id : 0,
          name: parameterName,
          byteOrder: parameterByteOrder,
          multiplyValue: int.parse(parameterMultiplyValue),
          isEnergy: isEnergyName.toLowerCase() == 'true' ? true : false,
          parameterGroupId: parameterGroupId,
          parameterGroupName: parameterGroupName,
          parameterUnitId: parameterUnitId,
          parameterUnitName: parameterUnitName,
          parameterType: parameterTypeId,
          parameterTypeName: parameterTypeName,
        );

        BlocProvider.of<ParameterBloc>(widget.viewContext)
            .add(SetParameter(parameter: parameterModel));
      } else {
        showMessage(StringsManager.the_fields_with_non_value_can_not_be_added.tr());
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

  void onchangeParameterGroupNameDropdown(String val) {
    parameterGroupName = val;
  }

  void onchangeParameterUnitNameDropdown(String val) {
    parameterUnitName = val;
  }

  void onchangeParameterTypeNameDropdown(String val) {
    parameterTypeName = val;
  }

  void onchangeIsEnergyDropdown(String val) {
    isEnergyName = val;
  }

  @override
  void initState() {
    super.initState();
    _parameterNameController = TextEditingController();
    _parameterByteOrderController = TextEditingController();
    _parameterMultiplyValueController = TextEditingController();
    _parameterNameController.text = widget.isEdit ? widget.parameter.name : '';
    _parameterByteOrderController.text =
        widget.isEdit ? widget.parameter.byteOrder : '';
    _parameterMultiplyValueController.text =
        widget.isEdit ? widget.parameter.multiplyValue.toString() : '';

    parameterGroups = widget.parameterGropsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.parameterGropsList.result!.map((e) => e.id).toList(),
            widget.parameterGropsList.result!.map((e) => e.name).toList());

    startParameterGroupIndex = widget.isEdit
        ? parameterGroups.keys
            .toList()
            .indexOf(widget.parameter.parameterGroupId)
        : 0;
    parameterGroupName =
        parameterGroups.values.elementAt(startParameterGroupIndex);

    parameterUnits = widget.parameterUnitsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.parameterUnitsList.result!.map((e) => e.id).toList(),
            widget.parameterUnitsList.result!.map((e) => e.name).toList());

    startParameterUnitIndex = widget.isEdit
        ? parameterUnits.keys.toList().indexOf(widget.parameter.parameterUnitId)
        : 0;
    parameterUnitName =
        parameterUnits.values.elementAt(startParameterUnitIndex);

    startParameterTypeIndex = widget.isEdit
        ? parameterTypes.keys.toList().indexOf(widget.parameter.parameterType)
        : 0;
    parameterTypeName =
        parameterTypes.values.elementAt(startParameterTypeIndex);

    startIsEnergyIndex = widget.isEdit
        ? isEnergy.values.toList().indexOf(widget.parameter.isEnergy.toString())
        : 0;
    isEnergyName = isEnergy.values.elementAt(startIsEnergyIndex);
  }

  @override
  void dispose() {
    // _parameterNameController.dispose();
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
                        controller: _parameterNameController,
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
                        label: StringsManager.parameter_group_name_with_two_dots.tr(),
                        items: parameterGroups.values.toList(),
                        onSelect: onchangeParameterGroupNameDropdown,
                        startIndex: startParameterGroupIndex,
                      ),
                      const Divider(),
                      RowDropdown(
                        label: StringsManager.parameter_unit_name_with_two_dots.tr(),
                        items: parameterUnits.values.toList(),
                        onSelect: onchangeParameterUnitNameDropdown,
                        startIndex: startParameterUnitIndex,
                      ),
                      const Divider(),
                      RowDropdown(
                        label: StringsManager.parameter_type_name_with_two_dots.tr(),
                        items: parameterTypes.values.toList(),
                        onSelect: onchangeParameterTypeNameDropdown,
                        startIndex: startParameterTypeIndex,
                      ),
                      const Divider(),
                      RowDropdown(
                        label: StringsManager.is_energy_with_two_dots.tr(),
                        items: isEnergy.values.toList(),
                        onSelect: onchangeIsEnergyDropdown,
                        startIndex: startIsEnergyIndex,
                      ),
                      const Divider(),
                      RowTextfield(
                        controller: _parameterByteOrderController,
                        label: StringsManager.byte_order_with_two_dots.tr(),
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
                        controller: _parameterMultiplyValueController,
                        label: StringsManager.multiply_value_with_two_dots.tr(),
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
                bloc: BlocProvider.of<ParameterBloc>(widget.viewContext),
                listener: (context, ParameterState state) {
                  if (state is ParameterLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<ParameterBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is ParameterLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is ParameterLoadError) {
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
                                    _parameterNameController.text.isNotEmpty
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
                                      addFunction: setParameterData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setParameterData),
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
