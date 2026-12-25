import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/shared_widgets/simple_text_field.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/settings/blocs/setting_bloc/setting_bloc.dart';
import 'package:ems/features/settings/models/setting_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/strings_manager/strings_manager.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({Key? key}) : super(key: key);

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: const SideMenu(),
        appBar: AppBar(
          backgroundColor: AppColors.appBarColor,
          title: Text(
            StringsManager.settings.tr(),
            style: Theme.of(context)
                .textTheme
                .displayLarge!
                .apply(color: AppColors.white),
          ),
          centerTitle: true,
        ),
        body: BlocProvider(
          create: (context) => SettingBloc()..add(FetchSettingData()),
          child: Builder(
            builder: (context) => BlocBuilder(
              bloc: BlocProvider.of<SettingBloc>(context),
              builder: (context, state) {
                if (state is SettingLoading) {
                  return const LoadingScreen();
                } else if (state is SettingLoaded) {
                  if (state.rebuildNUmber == 1) {
                    BlocProvider.of<SettingBloc>(context)
                        .add(FetchSettingData());
                    return const SizedBox();
                  }
                  return SettingsPage(
                    settingsModel: state.settingsModel!,
                  );
                } else if (state is SettingLoadError) {
                  return SimpleErrorWidget(
                    type: state.error.errorType,
                    body: state.error.msg,
                    canClose: false,
                    tryAgainFunction: () {
                      BlocProvider.of<SettingBloc>(context)
                          .add(FetchSettingData());
                    },
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ));
  }
}

class SettingsPage extends StatefulWidget {
  final SettingsModel settingsModel;
  const SettingsPage({Key? key, required this.settingsModel}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController _electricityTextEditingController;
  late TextEditingController _waterTextEditingController;
  late TextEditingController _gasTextEditingController;

  @override
  void initState() {
    _electricityTextEditingController = TextEditingController(
        text: (widget.settingsModel.result?.firstWhere(
                (element) => element.name!.contains('Electricity')))?.value ??
            '0');
    _waterTextEditingController = TextEditingController(
        text: (widget.settingsModel.result
                    ?.firstWhere((element) => element.name!.contains('Water')))
                ?.value ??
            '0');
    _gasTextEditingController = TextEditingController(
        text: (widget.settingsModel.result
                    ?.firstWhere((element) => element.name!.contains('Gas')))
                ?.value ??
            '0');

    super.initState();
  }

  final _formKeyElectricity = GlobalKey<FormState>();
  final _formKeyWater = GlobalKey<FormState>();
  final _formKeyGas = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: [
        Padding(
          padding:
              EdgeInsets.only(bottom: 30.h, top: 10.h, left: 10.w, right: 10.w),
          child: SizedBox(
            // height: MediaQuery.of(context).size.height,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(4), topRight: Radius.circular(4)),
              ),
              child: Padding(
                padding: EdgeInsets.only(top: 3.0.h),
                child: SizedBox(
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 8.h, horizontal: 5.w),
                          child: Text(
                            StringsManager.settings.tr(),
                            style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w700,
                                fontSize: 20.0.sp),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.0.w),
                          child: const Divider(color: Colors.black26),
                        ),
                        _buildElectricityTextField(),
                        _buildWaterTextField(),
                        _buildGasTextField(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 48.h),
          width: MediaQuery.of(context).size.width * 0.2,
          child: ElevatedButton(
            onPressed: () {
              if (_electricityTextEditingController.text.isNotEmpty &&
                  _waterTextEditingController.text.isNotEmpty &&
                  _gasTextEditingController.text.isNotEmpty) {
                if (_electricityTextEditingController.text !=
                    ((widget.settingsModel.result?.firstWhere((element) =>
                            element.name!.contains('Electricity')))?.value ??
                        'S')) {
                  _setSetting(
                      ((widget.settingsModel.result?.firstWhere((element) =>
                              element.name!.contains('Electricity')))?.id ??
                          1),
                      _electricityTextEditingController.text);
                }

                if (_waterTextEditingController.text !=
                    ((widget.settingsModel.result?.firstWhere(
                                (element) => element.name!.contains('Water')))
                            ?.value ??
                        'S')) {
                  _setSetting(
                      ((widget.settingsModel.result?.firstWhere(
                                  (element) => element.name!.contains('Water')))
                              ?.id ??
                          1),
                      _waterTextEditingController.text);
                }

                if (_gasTextEditingController.text !=
                    ((widget.settingsModel.result?.firstWhere(
                                (element) => element.name!.contains('Gas')))
                            ?.value ??
                        'S')) {
                  _setSetting(
                      ((widget.settingsModel.result?.firstWhere(
                                  (element) => element.name!.contains('Gas')))
                              ?.id ??
                          1),
                      _gasTextEditingController.text);
                }
              }
            },
            child:  Text(StringsManager.save.tr()),
          ),
        ),
      ],
    );
  }

  Widget _buildElectricityTextField() {
    return Form(
      key: _formKeyElectricity,
      child: SizedBox(
        width: 400.w,
        child: Row(
          children: [
            Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
              height: 48,
              width: 48,
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                "assets/icons/electric-station-svgrepo-com.svg",
                color: Colors.greenAccent[700],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(8.0),
                padding: const EdgeInsets.all(8.0),
                child: SimpleTextField(
                  color: Colors.black,
                  isPasswordField: false,
                  hint: "453.45",
                  textEditingController: _electricityTextEditingController,
                  textLabel: StringsManager.daily_electricity_benchmark.tr(),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return StringsManager.please_enter_all_required_information.tr();
                    }
                    if (!_checkInput(value)) {
                      return StringsManager.the_input_format_is_incorrect.tr();
                    }
                    return null;
                  },
                  onChanged: (value) {
                    if (_formKeyElectricity.currentState!.validate()) {}
                    setState(() {});
                  },
                  textInputType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                  ],
                  //onFieldSubmitted: ,
                ),
              ),
            ),
             Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                StringsManager.kWH.tr(),
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaterTextField() {
    return Form(
      key: _formKeyWater,
      child: SizedBox(
        width: 400.w,
        child: Row(
          children: [
            Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
              height: 48,
              width: 48,
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                "assets/icons/water-tap-svgrepo-com(2).svg",
                color: Colors.blueAccent,
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(8.0),
                child: SimpleTextField(
                  color: Colors.black,
                  isPasswordField: false,
                  hint: "453.45",
                  textEditingController: _waterTextEditingController,
                  textLabel: StringsManager.daily_water_benchmark.tr(),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return StringsManager.please_enter_all_required_information.tr();
                    }
                    if (!_checkInput(value)) {
                      return StringsManager.the_input_format_is_incorrect.tr();
                    }
                    return null;
                  },
                  onChanged: (value) {
                    if (_formKeyWater.currentState!.validate()) {}
                    setState(() {});
                  },
                  textInputType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                  ],
                  //onFieldSubmitted: ,
                ),
              ),
            ),
             Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "${StringsManager.m_2.tr()}\u{b3}",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGasTextField() {
    return Form(
      key: _formKeyGas,
      child: SizedBox(
        width: 400.w,
        child: Row(
          children: [
            Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
              height: 48,
              width: 48,
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                "assets/icons/fire.svg",
                color: Colors.red.shade600,
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(8.0),
                child: SimpleTextField(
                  color: Colors.black,
                  isPasswordField: false,
                  hint: "453.45",
                  textEditingController: _gasTextEditingController,
                  textLabel: StringsManager.daily_gas_benchmark.tr(),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return StringsManager.please_enter_all_required_information.tr();
                    }
                    if (!_checkInput(value)) {
                      return StringsManager.the_input_format_is_incorrect.tr();
                    }
                    return null;
                  },
                  onChanged: (value) {
                    if (_formKeyGas.currentState!.validate()) {}
                    setState(() {});
                  },
                  textInputType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                  ],
                  //onFieldSubmitted: ,
                ),
              ),
            ),
             Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "${StringsManager.m_2.tr()}\u{b3}",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _checkInput(String input) {
    int count = 0;
    for (int i = 0; i < input.length; i++) {
      if (input[i] == ".") {
        count++;
        if (count > 1) {
          return false;
        }
      }
    }
    return true;
  }

  void _setSetting(int id, String value) {
    BlocProvider.of<SettingBloc>(context).add(SetSettingData(
        settingModel:
            SettingModel(id: id, name: '', description: '', value: value)));
  }
}
