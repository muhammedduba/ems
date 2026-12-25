import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/parameter/blocs/parameter_group_bloc/parameter_group_bloc.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

class ParameterGroupRow extends StatefulWidget {
  const ParameterGroupRow(
      {required this.hight,
      required this.viewContext,
      required this.meterTypesList,
      this.isEdit = false,
      this.parameterGroup = const ParameterGroupModel(
          id: 0,
          name: '',
          meterTypeId: 0,
          meterTypeName: '',
          startRegister: 0,
          endRegister: 0)});
  final double hight;
  final BuildContext viewContext;
  final MeterTypesModel meterTypesList;
  final bool isEdit;
  final ParameterGroupModel parameterGroup;
  @override
  State<ParameterGroupRow> createState() => _ParameterGroupRowState();
}

class _ParameterGroupRowState extends State<ParameterGroupRow> {
  final _formKey = GlobalKey<FormState>();

  String meterTypeName = '';
  late int startMeterTypeindex;

  late TextEditingController _parameterGroupNameController;
  late TextEditingController _parameterGroupStartRegisterController;
  late TextEditingController _parameterGroupEndRegisterController;
  Map<int, String> meterTypes = <int, String>{};

  void setParameterGroupData() {
    if (_formKey.currentState!.validate()) {
      if (meterTypeName != StringsManager.non.tr()) {
        var parameterGroupName = _parameterGroupNameController.text;
        var parameterGroupStartRegister =
            _parameterGroupStartRegisterController.text;
        var parameterGroupEndRegister =
            _parameterGroupEndRegisterController.text;

        var meterTypeId = meterTypes.keys
            .firstWhere((element) => meterTypes[element] == meterTypeName);

        var parameterGroupModel = ParameterGroupModel(
            id: widget.isEdit ? widget.parameterGroup.id : 0,
            name: parameterGroupName,
            meterTypeId: meterTypeId,
            meterTypeName: meterTypeName,
            startRegister: int.parse(parameterGroupStartRegister),
            endRegister: int.parse(parameterGroupEndRegister));

        BlocProvider.of<ParameterGroupBloc>(widget.viewContext)
            .add(SetParameterGroup(parameterGroupModel: parameterGroupModel));
      } else {
        showMessage(
            StringsManager.meter_type_with_non_value_can_not_be_added_please_add_a_meter_type_first.tr());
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

  void onchangeMeterTypeNameDropdown(String val) {
    meterTypeName = val;
  }

  @override
  void initState() {
    super.initState();
    _parameterGroupNameController = TextEditingController();
    _parameterGroupStartRegisterController = TextEditingController();
    _parameterGroupEndRegisterController = TextEditingController();
    _parameterGroupNameController.text =
        widget.isEdit ? widget.parameterGroup.name : '';
    _parameterGroupStartRegisterController.text =
        widget.isEdit ? widget.parameterGroup.startRegister.toString() : '';
    _parameterGroupEndRegisterController.text =
        widget.isEdit ? widget.parameterGroup.endRegister.toString() : '';

    meterTypes = widget.meterTypesList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.meterTypesList.result!.map((e) => e.id).toList(),
            widget.meterTypesList.result!.map((e) => e.name).toList());
    startMeterTypeindex = widget.isEdit
        ? meterTypes.keys.toList().indexOf(widget.parameterGroup.meterTypeId)
        : 0;
    meterTypeName = meterTypes.values.elementAt(0);
  }

  @override
  void dispose() {
    //_parameterGroupNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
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
                        controller: _parameterGroupNameController,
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
                      RowTextfield(
                        controller: _parameterGroupStartRegisterController,
                        label: StringsManager.start_register_with_two_dots.tr(),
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
                        controller: _parameterGroupEndRegisterController,
                        label: StringsManager.end_register_with_two_dots.tr(),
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
                        label: StringsManager.meter_type_name_with_two_dots.tr(),
                        items: meterTypes.values.toList(),
                        onSelect: onchangeMeterTypeNameDropdown,
                        startIndex: startMeterTypeindex,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<ParameterGroupBloc>(widget.viewContext),
                listener: (context, ParameterGroupState state) {
                  if (state is ParameterGroupLoaded &&
                      state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<ParameterGroupBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is ParameterGroupLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is ParameterGroupLoadError) {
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
                                    _parameterGroupNameController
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
                                      addFunction: setParameterGroupData)),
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
                              addFunction: setParameterGroupData),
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
