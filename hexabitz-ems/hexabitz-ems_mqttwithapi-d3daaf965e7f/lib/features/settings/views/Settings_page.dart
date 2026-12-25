import 'package:ems/core/shared_widgets/simple_button.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_panel.dart';
import 'package:ems/core/design/ems_scaffold.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/shared_widgets/simple_text_field.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/settings/blocs/setting_bloc/setting_bloc.dart';
import 'package:ems/features/settings/models/setting_model.dart';
import 'package:material_ui/material_ui.dart';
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
    return EmsScaffold(
      title: StringsManager.settings.tr(),
      showFooter: false,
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
                  BlocProvider.of<SettingBloc>(context).add(FetchSettingData());
                  return const SizedBox();
                }
                return SettingsPage(settingsModel: state.settingsModel!);
              } else if (state is SettingLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<SettingBloc>(
                      context,
                    ).add(FetchSettingData());
                  },
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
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
      text:
          (widget.settingsModel.result?.firstWhere(
            (element) => element.name!.contains('Electricity'),
          ))?.value ??
          '0',
    );
    _waterTextEditingController = TextEditingController(
      text:
          (widget.settingsModel.result?.firstWhere(
            (element) => element.name!.contains('Water'),
          ))?.value ??
          '0',
    );
    _gasTextEditingController = TextEditingController(
      text:
          (widget.settingsModel.result?.firstWhere(
            (element) => element.name!.contains('Gas'),
          ))?.value ??
          '0',
    );

    super.initState();
  }

  final _formKeyElectricity = GlobalKey<FormState>();
  final _formKeyWater = GlobalKey<FormState>();
  final _formKeyGas = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    final tiles = [
      _buildElectricityTextField(),
      _buildWaterTextField(),
      _buildGasTextField(),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: EmsPanel(
        title: StringsManager.settings.tr(),
        icon: Icons.tune_rounded,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth >= 1080
                    ? (c.maxWidth - 32) / 3
                    : (c.maxWidth >= 700 ? (c.maxWidth - 16) / 2 : c.maxWidth);
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (var i = 0; i < tiles.length; i++)
                      EmsEntrance(
                        index: i,
                        child: SizedBox(width: w, child: tiles[i]),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: SizedBox(
                width: 200,
                child: SimpleButton(
                  title: StringsManager.save.tr(),
                  onPressed: () {
                    if (_electricityTextEditingController.text.isNotEmpty &&
                        _waterTextEditingController.text.isNotEmpty &&
                        _gasTextEditingController.text.isNotEmpty) {
                      if (_electricityTextEditingController.text !=
                          ((widget.settingsModel.result?.firstWhere(
                                (element) =>
                                    element.name!.contains('Electricity'),
                              ))?.value ??
                              'S')) {
                        _setSetting(
                          ((widget.settingsModel.result?.firstWhere(
                                (element) =>
                                    element.name!.contains('Electricity'),
                              ))?.id ??
                              1),
                          _electricityTextEditingController.text,
                        );
                      }

                      if (_waterTextEditingController.text !=
                          ((widget.settingsModel.result?.firstWhere(
                                (element) => element.name!.contains('Water'),
                              ))?.value ??
                              'S')) {
                        _setSetting(
                          ((widget.settingsModel.result?.firstWhere(
                                (element) => element.name!.contains('Water'),
                              ))?.id ??
                              1),
                          _waterTextEditingController.text,
                        );
                      }

                      if (_gasTextEditingController.text !=
                          ((widget.settingsModel.result?.firstWhere(
                                (element) => element.name!.contains('Gas'),
                              ))?.value ??
                              'S')) {
                        _setSetting(
                          ((widget.settingsModel.result?.firstWhere(
                                (element) => element.name!.contains('Gas'),
                              ))?.id ??
                              1),
                          _gasTextEditingController.text,
                        );
                      }
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(Color tone, Widget child) {
    return AnimatedContainer(
      duration: EmsMotion.base,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: EmsColors.surface,
        borderRadius: BorderRadius.circular(EmsRadius.lg),
        border: Border.all(color: EmsColors.line),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [tone.withValues(alpha: .07), EmsColors.surface],
        ),
      ),
      child: child,
    );
  }

  Widget _buildElectricityTextField() {
    return _tile(
      EmsColors.electricity,
      Form(
        key: _formKeyElectricity,
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: EmsColors.electricity.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(14),
                ),
                height: 48,
                width: 48,
                margin: const EdgeInsets.all(8.0),
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/icons/electric-station-svgrepo-com.svg",
                  colorFilter: const ColorFilter.mode(
                    EmsColors.electricity,
                    BlendMode.srcIn,
                  ),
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
                        return StringsManager
                            .please_enter_all_required_information
                            .tr();
                      }
                      if (!_checkInput(value)) {
                        return StringsManager.the_input_format_is_incorrect
                            .tr();
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (_formKeyElectricity.currentState!.validate()) {}
                      setState(() {});
                    },
                    textInputType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                    ],
                    //onFieldSubmitted: ,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16),
                child: Text(
                  StringsManager.kWH.tr(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: EmsColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWaterTextField() {
    return _tile(
      EmsColors.water,
      Form(
        key: _formKeyWater,
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: EmsColors.water.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(14),
                ),
                height: 48,
                width: 48,
                margin: const EdgeInsets.all(8.0),
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/icons/water-tap-svgrepo-com(2).svg",
                  colorFilter: const ColorFilter.mode(
                    EmsColors.water,
                    BlendMode.srcIn,
                  ),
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
                        return StringsManager
                            .please_enter_all_required_information
                            .tr();
                      }
                      if (!_checkInput(value)) {
                        return StringsManager.the_input_format_is_incorrect
                            .tr();
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (_formKeyWater.currentState!.validate()) {}
                      setState(() {});
                    },
                    textInputType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                    ],
                    //onFieldSubmitted: ,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16),
                child: Text(
                  "${StringsManager.m_2.tr()}\u{b3}",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: EmsColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGasTextField() {
    return _tile(
      EmsColors.gas,
      Form(
        key: _formKeyGas,
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: EmsColors.gas.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(14),
                ),
                height: 48,
                width: 48,
                margin: const EdgeInsets.all(8.0),
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/icons/fire.svg",
                  colorFilter: const ColorFilter.mode(
                    EmsColors.gas,
                    BlendMode.srcIn,
                  ),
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
                        return StringsManager
                            .please_enter_all_required_information
                            .tr();
                      }
                      if (!_checkInput(value)) {
                        return StringsManager.the_input_format_is_incorrect
                            .tr();
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (_formKeyGas.currentState!.validate()) {}
                      setState(() {});
                    },
                    textInputType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                    ],
                    //onFieldSubmitted: ,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 16),
                child: Text(
                  "${StringsManager.m_2.tr()}\u{b3}",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: EmsColors.muted,
                  ),
                ),
              ),
            ],
          ),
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
    BlocProvider.of<SettingBloc>(context).add(
      SetSettingData(
        settingModel: SettingModel(
          id: id,
          name: '',
          description: '',
          value: value,
        ),
      ),
    );
  }
}
