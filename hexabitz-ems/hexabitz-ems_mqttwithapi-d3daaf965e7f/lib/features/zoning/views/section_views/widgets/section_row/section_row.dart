import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/section_bloc/section_bloc.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SectionRow extends StatefulWidget {
  const SectionRow({
    required this.hight,
    required this.viewContext,
    required this.floorsList,
    this.isEdit = false,
    this.section = const SectionModel(
        id: 0, name: '_', floorId: 0, floorName: '_'),
  });
  final double hight;
  final BuildContext viewContext;
  final FloorsModel floorsList;
  final bool isEdit;
  final SectionModel section;
  @override
  State<SectionRow> createState() => _SectionRowState();
}

class _SectionRowState extends State<SectionRow> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController _sectionNameTextfieldController =
      TextEditingController();
  String floorName = '';
  late int floorStartIndex;
  Map<int, String> floors = <int, String>{};

  void setSectionData() {
    if (_formKey.currentState!.validate()) {
      if (floorName != StringsManager.non.tr()) {
        var sectionName = _sectionNameTextfieldController.text;
        var floorId =
            floors.keys.firstWhere((element) => floors[element] == floorName);
        var sectionModel = SectionModel(
          id: widget.isEdit ? widget.section.id : 0,
          name: sectionName,
          floorId: floorId,
          floorName: floorName,
        );
        BlocProvider.of<SectionBloc>(widget.viewContext)
            .add(SetSectionData(sectionModel: sectionModel));
      } else {
        showMessage(
            StringsManager.floor_with_non_value_can_not_be_added_please_add_a_floor_first.tr());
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
    floorName = val;
  }

  @override
  void initState() {
    super.initState();
    _sectionNameTextfieldController = TextEditingController();
    _sectionNameTextfieldController.text =
        widget.isEdit ? widget.section.name : '';
    floors = widget.floorsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(widget.floorsList.result!.map((e) => e.id).toList(),
            widget.floorsList.result!.map((e) => e.name).toList());
    floorStartIndex = widget.isEdit
        ? floors.keys.toList().indexOf(widget.section.floorId)
        : 0;
    floorName = floors.values.elementAt(floorStartIndex);
  }

  @override
  void dispose() {
    // _sectionNameTextfieldController.dispose();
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
                        controller: _sectionNameTextfieldController,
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
                        label: StringsManager.floor_name_with_two_dots.tr(),
                        items: floors.values.toList(),
                        onSelect: onchangeCityNameDropdown,
                        startIndex: floorStartIndex,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<SectionBloc>(widget.viewContext),
                listener: (context, SectionState state) {
                  if (state is SectionLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<SectionBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is SectionLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is SectionLoadError) {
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
                                    _sectionNameTextfieldController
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
                                      addFunction: setSectionData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setSectionData),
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
