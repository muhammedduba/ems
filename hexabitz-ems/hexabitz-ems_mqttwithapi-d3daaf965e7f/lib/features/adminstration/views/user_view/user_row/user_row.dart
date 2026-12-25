import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/shared_widgets/row_dropdown.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/adminstration/bloc/user_bloc/user_bloc.dart';
import 'package:ems/features/adminstration/models/user_model/users_model.dart';
import 'package:ems/features/adminstration/views/user_view/user_row/user_row_bottom_widget.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:form_field_validator/form_field_validator.dart';

import '../../../../../core/ui_helpers/platform.dart';

class UserRow extends StatefulWidget {
  const UserRow(
      {required this.hight,
      required this.viewContext,
      required this.buildingsList,
      required this.apartmentsList,
      this.isEdit = false,
      this.user = const UserModel(
          id: 0,
          userName: '',
          role: 1,
          roleName: '',
          password: '',
          firstName: '',
          lastName: '',
          buildingId: 0,
          buildingName: '',
          apartmentId: 0,
          apartmentName: '')});
  final double hight;
  final BuildContext viewContext;
  final BuildingsModel buildingsList;
  final ApartmentsModel apartmentsList;
  final bool isEdit;
  final UserModel user;
  @override
  State<UserRow> createState() => _UserRowState();
}

class _UserRowState extends State<UserRow> {
  String buildingName = '';
  late int startBuildingindex;

  String apartmentName = '';
  late int startapartmentindex;

  String roleName = '';
  late int startRoleindex;

  late TextEditingController _userNameController;
  late TextEditingController _userFirstNameController;
  late TextEditingController _userLastNameController;
  late TextEditingController _userPassowrdController;
  final _formKey = GlobalKey<FormState>();
  Map<int, String> buildings = <int, String>{};
  Map<int, String> apartments = <int, String>{};
  Map<int, String> roles = {1: StringsManager.admin.tr(), 2: StringsManager.operator.tr(), 3: StringsManager.owner.tr(), 4: StringsManager.renter.tr()};
  //String pattern = r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';

  final passwordValidator = MultiValidator([
    RequiredValidator(errorText: StringsManager.password_is_required.tr()),
    MinLengthValidator(6, errorText: StringsManager.password_must_be_at_least_6_digits_long.tr()),
    PatternValidator(r'(?=.*?[0-9])',
        errorText: StringsManager.password_must_have_at_least_one_digit.tr())
  ]);

  void setUserData() {
    if (_formKey.currentState!.validate()) {
      if ((buildingName == StringsManager.non.tr() && roleName == StringsManager.operator.tr()) ||
          ((apartmentName == StringsManager.non.tr() &&
              (roleName == StringsManager.owner.tr() || roleName == StringsManager.renter.tr())))) {
        roleName == StringsManager.operator.tr()
            ? showMessage(
            StringsManager.buildings_cannot_be_added.tr())
            : showMessage(
            StringsManager.apartments_cannot_be_added.tr());
      } else {
        var userName = _userNameController.text;
        var userFirstName = _userFirstNameController.text;
        var userLastName = _userLastNameController.text;

        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingName);

        var apartmentId = apartments.keys
            .firstWhere((element) => apartments[element] == apartmentName);

        var roleId =
            roles.keys.firstWhere((element) => roles[element] == roleName);

        var userModel = UserModel(
          id: widget.isEdit ? widget.user.id : 0,
          userName: userName,
          role: roleId,
          roleName: roleName,
          password: _userPassowrdController.text,
          firstName: userFirstName,
          lastName: userLastName,
          buildingId: (roleId == 2) ? buildingId : 0,
          buildingName: (roleId == 2) ? buildingName : '',
          apartmentId: (roleId == 3 || roleId == 4) ? apartmentId : 0,
          apartmentName: (roleId == 3 || roleId == 4) ? apartmentName : '',
        );
        BlocProvider.of<UserBloc>(widget.viewContext)
            .add(SetUserData(userModel: userModel));
      }
    }
  }

  void onchangeBuildingNameDropdown(String val) {
    buildingName = val;
  }

  void onchangeApartmentNameDropdown(String val) {
    apartmentName = val;
  }

  void onchangeRoleNameDropdown(String val) {
    setState(() {
      roleName = val;
    });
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

  @override
  void initState() {
    super.initState();
    if (AppSettings.userType != 1) roles.removeWhere((key, value) => key == 1);
    _userNameController = TextEditingController();
    _userFirstNameController = TextEditingController();
    _userLastNameController = TextEditingController();
    _userPassowrdController = TextEditingController();
    _userNameController.text = widget.isEdit ? widget.user.userName : '';
    _userFirstNameController.text =
        widget.isEdit ? widget.user.firstName.toString() : '';
    _userLastNameController.text =
        widget.isEdit ? widget.user.lastName.toString() : '';
    _userPassowrdController.text =
        widget.isEdit ? widget.user.password.toString() : '';

    buildings = widget.buildingsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.buildingsList.result!.map((e) => e.id).toList(),
            widget.buildingsList.result!.map((e) => e.name).toList());
    startBuildingindex = widget.isEdit
        ? buildings.keys.toList().indexOf(widget.user.buildingId!)
        : 0;
    buildingName = buildings.values
        .elementAt(startBuildingindex == -1 ? 0 : startBuildingindex);

    apartments = widget.apartmentsList.result!.isEmpty
        ? {0: StringsManager.non.tr()}
        : Map.fromIterables(
            widget.apartmentsList.result!.map((e) => e.id).toList(),
            widget.apartmentsList.result!.map((e) => e.name).toList());
    startapartmentindex = widget.isEdit
        ? apartments.keys.toList().indexOf(widget.user.apartmentId!)
        : 0;
    apartmentName = apartments.values
        .elementAt(startapartmentindex == -1 ? 0 : startapartmentindex);

    startRoleindex =
        widget.isEdit ? roles.keys.toList().indexOf(widget.user.role) : 0;
    roleName = roles.values.elementAt(startRoleindex);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(child: LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Card(
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.always,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      RowTextfield(
                        controller: _userNameController,
                        label: StringsManager.username_with_two_dots.tr(),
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
                        controller: _userFirstNameController,
                        label: StringsManager.first_name_with_two_dots.tr(),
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
                        controller: _userLastNameController,
                        label: StringsManager.last_name_with_two_dots.tr(),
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
                        controller: _userPassowrdController,
                        label: StringsManager.password_with_two_dots.tr(),
                        parentContext: context,
                        validator: passwordValidator,
                      ),
                      const Divider(),
                      RowDropdown(
                        label: StringsManager.user_role_with_two_dots.tr(),
                        items: roles.values.toList(),
                        onSelect: onchangeRoleNameDropdown,
                        startIndex: startRoleindex,
                      ),
                      if (roleName == StringsManager.operator.tr()) const Divider(),
                      if (roleName == StringsManager.operator.tr())
                        RowDropdown(
                          label: StringsManager.building_name_with_two_dots.tr(),
                          items: buildings.values.toList(),
                          onSelect: onchangeBuildingNameDropdown,
                          startIndex: startBuildingindex,
                        ),
                      if (roleName == StringsManager.renter.tr() || roleName == StringsManager.owner.tr())
                        const Divider(),
                      if (roleName == StringsManager.renter.tr() || roleName == StringsManager.owner.tr())
                        RowDropdown(
                          label: StringsManager.apartment_name_with_two_dots.tr(),
                          items: apartments.values.toList(),
                          onSelect: onchangeApartmentNameDropdown,
                          startIndex: startapartmentindex,
                        ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<UserBloc>(widget.viewContext),
                listener: (context, UserState state) {
                  if (state is UserLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<UserBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is UserLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is UserLoadError) {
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
                                    _userNameController.text.isNotEmpty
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
                                  child: UserRowButtomWidget(
                                      isEdit: widget.isEdit,
                                      addFunction: setUserData,
                                      endOwnerShip: endApartmentOwnership)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: UserRowButtomWidget(
                              isEdit: widget.isEdit,
                              addFunction: setUserData,
                              endOwnerShip: endApartmentOwnership),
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

  Future<void> endApartmentOwnership() async {
    if (!CurrentPlatform.isWeb()) {
      await FlutterPlatformAlert.playAlertSound();

      await FlutterPlatformAlert.showCustomAlert(
              windowTitle: StringsManager.warning.tr(),
              text: StringsManager.are_you_sure_you_want_to_end_apartment_ownership.tr(),
              positiveButtonTitle: StringsManager.delete.tr(),
              negativeButtonTitle: StringsManager.cancel.tr(),
              options: FlutterPlatformAlertOption(
                  additionalWindowTitleOnWindows: StringsManager.end_user_property.tr(),
                  showAsLinksOnWindows: false))
          .then((value) {
        if (value == CustomButton.positiveButton) {
          BlocProvider.of<UserBloc>(widget.viewContext).add(EndConsumerProperty(
              consumerId: widget.user.id,
              apartmentId: widget.user.apartmentId));
          Navigator.of(context).pop();
        }
      });
    } else {
      AwesomeDialog(
        width: 400,
        context: context,
        animType: AnimType.scale,
        dialogType: DialogType.warning,
        title: StringsManager.end_apartment_ownership.tr(),
        desc: StringsManager.are_you_sure_you_want_to_end_apartment_ownership.tr(),
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        descTextStyle: TextStyle(fontSize: 18),
        btnOkOnPress: () {
          BlocProvider.of<UserBloc>(widget.viewContext).add(EndConsumerProperty(
              consumerId: widget.user.id,
              apartmentId: widget.user.apartmentId));
        },
        btnCancelOnPress: () {},
      )..show();
    }
  }
}
