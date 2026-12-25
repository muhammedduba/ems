import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/shared_widgets/row_textfield.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/account/blocs/account_bloc.dart';
import 'package:ems/features/tag/bloc/tag_bloc.dart';
import 'package:ems/features/tag/models/tag_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/strings_manager/strings_manager.dart';

class ChangeCredentialsWidget extends StatefulWidget {
  const ChangeCredentialsWidget({
    required this.hight,
  });
  final double hight;
  @override
  State<ChangeCredentialsWidget> createState() =>
      _ChangeCredentialsWidgetState();
}

class _ChangeCredentialsWidgetState extends State<ChangeCredentialsWidget> {
  late TextEditingController _userNameController;
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  final _formkey = GlobalKey<FormState>();

  void changeCredentials(BuildContext accContext) {
    if (_formkey.currentState!.validate()) {
      var newU = _userNameController.text;
      var newF = _firstNameController.text;
      var newL = _lastNameController.text;
      BlocProvider.of<AccountBloc>(accContext).add(ChangeCredentials(
          newUserName: newU, newFirstName: newF, newLastName: newL));
    }
  }

  @override
  void initState() {
    super.initState();
    _userNameController = TextEditingController();
    _userNameController.text = AppSettings.clientModel!.username!;
    _firstNameController = TextEditingController();
    _firstNameController.text = AppSettings.clientModel!.firstName!;
    _lastNameController = TextEditingController();
    _lastNameController.text = AppSettings.clientModel!.lastName!;
  }

  @override
  void dispose() {
    //  _tagRowTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountBloc(),
      child: Card(child: LayoutBuilder(
        builder: (context, constraints) {
          return Form(
            key: _formkey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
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
                RowTextfield(
                  controller: _firstNameController,
                  label: StringsManager.first_name_with_two_dots.tr(),
                  parentContext: context,
                  validator: (value) {
                    if (value!.isEmpty || value == '') {
                      return StringsManager.this_field_cannot_be_empty.tr();
                    }
                    return null;
                  },
                ),
                RowTextfield(
                  controller: _lastNameController,
                  label: StringsManager.last_name_with_two_dots.tr(),
                  parentContext: context,
                  validator: (value) {
                    if (value!.isEmpty || value == '') {
                      return StringsManager.this_field_cannot_be_empty.tr();
                    }
                    return null;
                  },
                ),
                SizedBox(
                  child: BlocListener(
                    bloc: BlocProvider.of<AccountBloc>(context),
                    listener: (context, AccountState state) {
                      if (state is AccountLoaded && state.rebuildNUmber == 1) {
                        Navigator.pop(context);
                      }
                    },
                    child: BlocBuilder(
                      bloc: BlocProvider.of<AccountBloc>(context),
                      builder: (context, state) {
                        if (state is AccountLoading) {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is AccountLoadError) {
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
                                      child: RowButtomWidget(addFunction: () {
                                        changeCredentials(context);
                                      })),
                                ],
                              ),
                            ),
                          );
                        } else {
                          return SizedBox(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  right: 5, top: 12, bottom: 12),
                              child: RowButtomWidget(addFunction: () {
                                changeCredentials(context);
                              }),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      )),
    );
  }
}
