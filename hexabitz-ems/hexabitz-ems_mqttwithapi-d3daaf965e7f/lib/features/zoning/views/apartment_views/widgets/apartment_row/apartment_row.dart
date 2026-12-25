import 'package:ems/core/design/ems_form.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/zoning/blocs/apartment_bloc/apartment_bloc.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ApartmentRow extends StatefulWidget {
  const ApartmentRow(
      {required this.hight,
      required this.viewContext,
      required this.sectionsList,
      this.isEdit = false,
      this.apartment = const ApartmentModel(
          id: 0,
          name: '_',
          sectionId: 0,
          sectionName: '_',
          roomNumber: 0,
          description: '_')});
  final double hight;
  final BuildContext viewContext;
  final SectionsModel sectionsList;
  final bool isEdit;
  final ApartmentModel apartment;
  @override
  State<ApartmentRow> createState() => _ApartmentRowState();
}

class _ApartmentRowState extends State<ApartmentRow> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _apartmentNameTextfieldController;
  late TextEditingController _apartmentRoomNumberTextfieldController;
  late TextEditingController _apartmentDescriptionTextfieldController;
  String sectionName = '';
  late int startSectionIndex;

  Map<int, String> sections = <int, String>{};

  void setApartmentData() {
    if (_formKey.currentState!.validate()) {
      if (sectionName == StringsManager.non.tr()) {
        showMessage(
            StringsManager.sections_with_non_value_can_not_be_added_please_add_a_section_first.tr());
      } else {
        var apartmentName = _apartmentNameTextfieldController.text;
        var apartmentRoomNumber = _apartmentRoomNumberTextfieldController.text;
        var apartmentStreetAdress =
            _apartmentDescriptionTextfieldController.text;
        var sectionId = sections.keys
            .firstWhere((element) => sections[element] == sectionName);
        var apartmentModel = ApartmentModel(
            id: widget.isEdit ? widget.apartment.id : 0,
            name: apartmentName,
            roomNumber: int.parse(apartmentRoomNumber),
            sectionId: sectionId,
            sectionName: sectionName,
            description: apartmentStreetAdress);
        BlocProvider.of<ApartmentBloc>(widget.viewContext)
            .add(SetApartmentData(apartmentModel: apartmentModel));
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
    sectionName = val;
  }

  @override
  void initState() {
    super.initState();
    _apartmentNameTextfieldController = TextEditingController();
    _apartmentRoomNumberTextfieldController = TextEditingController();
    _apartmentDescriptionTextfieldController = TextEditingController();
    _apartmentNameTextfieldController.text =
        widget.isEdit ? widget.apartment.name : '';
    _apartmentRoomNumberTextfieldController.text =
        widget.isEdit ? widget.apartment.roomNumber.toString() : '';
    _apartmentDescriptionTextfieldController.text =
        widget.isEdit ? widget.apartment.description : '';
    sections = widget.sectionsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.sectionsList.result!.map((e) => e.id).toList(),
            widget.sectionsList.result!.map((e) => e.name).toList());
    startSectionIndex = widget.isEdit
        ? sections.keys.toList().indexOf(widget.apartment.sectionId)
        : 0;
    sectionName = sections.values.elementAt(startSectionIndex);
  }

  @override
  void dispose() {
    //  _apartmentNameTextfieldController.dispose();
    // _apartmentRoomNumberTextfieldController.dispose();
    //  _apartmentDescriptionTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EmsFormCard(
      child: LayoutBuilder(builder: (context, constraints) {
        return Column(
          children: [
            EmsFormCard(
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.always,
                child: Column(
                  children: [
                    RowTextfield(
                      controller: _apartmentNameTextfieldController,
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
                      label: StringsManager.section_name_with_two_dots.tr(),
                      items: sections.values.toList(),
                      onSelect: onchangeCityNameDropdown,
                      startIndex: startSectionIndex,
                    ),
                    const Divider(),
                    RowTextfield(
                      controller: _apartmentRoomNumberTextfieldController,
                      label: StringsManager.room_number_with_two_dots.tr(),
                      parentContext: context,
                      validator: (value) {
                        if (value!.isEmpty || value == '') {
                          return StringsManager.this_field_cannot_be_empty.tr();
                        }
                        return null;
                      },
                      hint: StringsManager.accepts_digits_only.tr(),
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly
                      ],
                    ),
                    const Divider(),
                    RowTextfield(
                      controller: _apartmentDescriptionTextfieldController,
                      label: StringsManager.description_with_two_dots.tr(),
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
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<ApartmentBloc>(widget.viewContext),
                listener: (context, ApartmentState state) {
                  if (state is ApartmentLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<ApartmentBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is ApartmentLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is ApartmentLoadError) {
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
                                    _apartmentNameTextfieldController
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
                                      addFunction: setApartmentData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setApartmentData),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
