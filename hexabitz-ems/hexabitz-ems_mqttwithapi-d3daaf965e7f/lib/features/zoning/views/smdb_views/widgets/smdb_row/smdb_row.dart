import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/smdb_bloc/smdb_bloc.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SMDBRow extends StatefulWidget {
  const SMDBRow(
      {required this.hight,
      required this.viewContext,
      required this.mdbsList,
      this.isEdit = false,
      this.smdb =
          const SMDBModel(id: 0, name: '_', mdbId: 0, mdbName: '_')});
  final double hight;
  final BuildContext viewContext;
  final MDBsModel mdbsList;
  final bool isEdit;
  final SMDBModel smdb;
  @override
  State<SMDBRow> createState() => _SMDBRowState();
}

class _SMDBRowState extends State<SMDBRow> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _smdbNameTextfieldController;
  String mdbName = '';
  late int startMdbIndex;
  Map<int, String> mdbs = <int, String>{};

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

  void setSMDBData() {
    if (_formKey.currentState!.validate()) {
      if (mdbName != StringsManager.non.tr()) {
        var smdbName = _smdbNameTextfieldController.text;
        var mdbId = mdbs.keys.firstWhere((element) => mdbs[element] == mdbName);
        var smdbModel = SMDBModel(
          id: widget.isEdit ? widget.smdb.id : 0,
          name: smdbName,
          mdbId: mdbId,
          mdbName: mdbName,
        );
        BlocProvider.of<SMDBBloc>(widget.viewContext)
            .add(SetSmDBData(smDBModel: smdbModel));
      } else {
        showMessage(
            StringsManager.mdb_with_non_value_can_not_be_added_please_add_a_mdb_first.tr());
      }
    }
  }

  void onchangeCityNameDropdown(String val) {
    mdbName = val;
  }

  @override
  void initState() {
    super.initState();
    _smdbNameTextfieldController = TextEditingController();
    _smdbNameTextfieldController.text = widget.isEdit ? widget.smdb.name : '';
    mdbs = widget.mdbsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(widget.mdbsList.result!.map((e) => e.id).toList(),
            widget.mdbsList.result!.map((e) => e.name).toList());
    startMdbIndex =
        widget.isEdit ? mdbs.keys.toList().indexOf(widget.smdb.mdbId) : 0;
    mdbName = mdbs.values.elementAt(startMdbIndex);
  }

  @override
  void dispose() {
    //_smdbNameTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(child: LayoutBuilder(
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
                        controller: _smdbNameTextfieldController,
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
                        label: StringsManager.mdb_name_with_two_dots.tr(),
                        items: mdbs.values.toList(),
                        onSelect: onchangeCityNameDropdown,
                        startIndex: startMdbIndex,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<SMDBBloc>(widget.viewContext),
                listener: (context, SMDBState state) {
                  if (state is SMDBLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<SMDBBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is SMDBLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is SMDBLoadError) {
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
                                    _smdbNameTextfieldController.text.isNotEmpty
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
                                      addFunction: setSMDBData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setSMDBData),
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
