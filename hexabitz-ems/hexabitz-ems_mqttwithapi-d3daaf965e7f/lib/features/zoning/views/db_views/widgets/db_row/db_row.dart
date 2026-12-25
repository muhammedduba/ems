import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/db_bloc/db_bloc.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DBRow extends StatefulWidget {
  const DBRow(
      {required this.hight,
      required this.viewContext,
      required this.smdbsList,
      this.isEdit = false,
      this.db =
          const DBModel(id: 0, name: '_', smdbId: 0, smdbName: '_')});
  final double hight;
  final BuildContext viewContext;
  final SMDBsModel smdbsList;
  final bool isEdit;
  final DBModel db;
  @override
  State<DBRow> createState() => _DBRowState();
}

class _DBRowState extends State<DBRow> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _dbNameTextfieldController;
  String smdbName = '';
  late int startSmdbIndex;
  Map<int, String> smdbs = <int, String>{};

  void setDBData() {
    if (_formKey.currentState!.validate()) {
      if (smdbName != StringsManager.non.tr()) {
        var dbName = _dbNameTextfieldController.text;
        var smdbId =
            smdbs.keys.firstWhere((element) => smdbs[element] == smdbName);
        var dbModel = DBModel(
          id: widget.isEdit ? widget.db.id : 0,
          name: dbName,
          smdbId: smdbId,
          smdbName: smdbName,
        );
        BlocProvider.of<DBBloc>(widget.viewContext)
            .add(SetDBData(dbModel: dbModel));
      } else {
        showMessage(
            StringsManager.smdb_with_non_value_can_not_be_added_please_add_a_smdb_first.tr());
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
    smdbName = val;
  }

  @override
  void initState() {
    super.initState();
    _dbNameTextfieldController = TextEditingController();
    _dbNameTextfieldController.text = widget.isEdit ? widget.db.name : '';
    smdbs = widget.smdbsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(widget.smdbsList.result!.map((e) => e.id).toList(),
            widget.smdbsList.result!.map((e) => e.name).toList());
    startSmdbIndex =
        widget.isEdit ? smdbs.keys.toList().indexOf(widget.db.smdbId) : 0;
    smdbName = smdbs.values.elementAt(startSmdbIndex);
  }

  @override
  void dispose() {
    // _dbNameTextfieldController.dispose();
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
                        controller: _dbNameTextfieldController,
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
                        label: StringsManager.smdb_name_with_tow_dots.tr(),
                        items: smdbs.values.toList(),
                        onSelect: onchangeCityNameDropdown,
                        startIndex: startSmdbIndex,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<DBBloc>(widget.viewContext),
                listener: (context, DBState state) {
                  if (state is DBLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<DBBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is DBLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is DBLoadError) {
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
                                    _dbNameTextfieldController.text.isNotEmpty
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
                                      RowButtomWidget(addFunction: setDBData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setDBData),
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
