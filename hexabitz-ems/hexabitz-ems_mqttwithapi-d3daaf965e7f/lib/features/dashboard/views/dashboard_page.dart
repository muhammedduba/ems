import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/dashboard/blocs/dashboard_bloc/dashboard_bloc.dart';
import 'package:ems/features/dashboard/models/MyData.dart';
import 'package:ems/features/dashboard/models/admin_dashboard_model.dart';
import 'package:ems/features/dashboard/models/user_dashboard_model.dart';
import 'package:ems/features/dashboard/views/my_fields.dart';
import 'package:ems/features/dashboard/views/storage_details.dart';
import 'package:ems/features/dashboard/views/widgets/badge.dart';
import 'package:ems/features/dashboard/views/widgets/user_porfile_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:rebirth/rebirth.dart';

import '../../../core/settings/app_settings.dart';
import '../../../core/ui_helpers/platform.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  void _changeLanguage() {
    StorageService().changeAppLanguage();
    WidgetRebirth.createRebirth(context: context);
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return BlocProvider(
      create: (context) => DashboardBloc()..add(FetchDashboardData()),
      child: Scaffold(
        drawer: const SideMenu(),
        appBar: AppBar(
          backgroundColor: AppColors.appBarColor,
          title: Text(
            StringsManager.dashboard.tr(),
            style: Theme.of(context)
                .textTheme
                .displayLarge!
                .apply(color: AppColors.white),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(bottom: 0, right: 15),
              child: Badge(
                child: IconButton(
                    onPressed: () {
                      Navigator.of(context)
                          .pushReplacementNamed(AppRoutes.Notifications_PAGE);
                    },
                    icon: const Icon(
                      Icons.notifications,
                      size: 35,
                    )),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: InkWell(
                borderRadius: BorderRadius.all(Radius.circular(25)),
                onTap: () {
                  showUserProfileOverlay(context);
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.account_circle,
                      size: 35,
                    ),
                    // SizedBox(
                    //   width: 5,
                    // ),
                    // Text(
                    //   AppSettings.clientModel!.username.toString(),
                    //   style: TextStyle(fontWeight: FontWeight.bold),
                    // ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: IconButton(
                  onPressed: () {
                    _changeLanguage();
                  },
                  icon: Icon(
                    Icons.language,
                    size: 35,
                  )),
            ),
          ],
        ),
        body: Builder(
          builder: (context) => BlocBuilder(
            bloc: BlocProvider.of<DashboardBloc>(context),
            builder: (context, state) {
              if (state is DashboardLoading) {
                return const LoadingScreen();
              } else if (state is DashboardLoaded) {
                // updateAppBar();
                if (BlocProvider.of<PermissionBloc>(context).rolesModelBloc ==
                    null) {
                  BlocProvider.of<PermissionBloc>(context)
                      .add(FetchPermissionsData());
                }
                return DashboardView(
                  adminDashboard: state.adminDashboard,
                );
              } else if (state is DashboardLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<DashboardBloc>(context)
                        .add(FetchDashboardData());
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

  @override
  void initState() {
    _setThemes();
    super.initState();
  }

  void _setThemes() async {
    String themeName = await StorageService().read('Admin_Theme') ?? "theme1";
    Provider.of<ThemeChart>(context, listen: false)
        .changeAdminThemes(themeName);
    themeName = await StorageService().read('Users_Theme') ?? "theme1";
    Provider.of<ThemeChart>(context, listen: false)
        .changeUsersThemes(themeName);
    themeName = await StorageService().read('Form_Theme') ?? "Horizontal";
    Provider.of<ThemeChart>(context, listen: false).changeFormThemes(themeName);
  }

  void updateAppBar() {
    setState(() {});
  }
}

class DashboardView extends StatefulWidget {
  final AdminDashboard? adminDashboard;
  final UserDashboard? userDashboard;

  const DashboardView({Key? key, this.adminDashboard, this.userDashboard})
      : super(key: key);

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late TransformationController _transformationController;
  double _scale = 1.0;
  double _previousScale = 1.0;
  int daysInMonth = 30;

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);

    return Center(
      child: (CurrentPlatform.isMobile() || kIsWeb)
          ? _dashBored()
          : InteractiveViewer(
              onInteractionStart: (ScaleStartDetails details) {
                if ((RawKeyboard.instance.keysPressed
                        .contains(LogicalKeyboardKey.controlRight)) ||
                    (RawKeyboard.instance.keysPressed
                        .contains(LogicalKeyboardKey.controlLeft))) {
                  if (_scale >= 1.0) {
                    _previousScale = _scale;
                  } else {
                    _scale = 1.0;
                    setState(() {});
                  }
                }
                setState(() {});
              },
              onInteractionUpdate: (ScaleUpdateDetails details) {
                if ((RawKeyboard.instance.keysPressed
                        .contains(LogicalKeyboardKey.controlRight)) ||
                    (RawKeyboard.instance.keysPressed
                        .contains(LogicalKeyboardKey.controlLeft))) {
                  if (_scale >= 1.0) {
                    _scale = _previousScale * details.scale;
                  } else {
                    _scale = 1.0;
                    setState(() {});
                  }
                }
                setState(() {});
              },
              onInteractionEnd: (ScaleEndDetails details) {
                _previousScale = 1.0;
                if (_scale < 1.0) {
                  _scale = 1.0;
                }
                setState(() {});
              },
              transformationController: _transformationController,
              minScale: _scale,
              maxScale: _scale,
              child: _dashBored()),
    );
  }

  Widget _dashBored() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Consumer<ThemeChart>(builder: (context, themeChart, child) {
        if (themeChart.formThemes == "Vertical") {
          return _verticalForm();
        }
        return _horizontalForm();
      }),
    );
  }

  Widget _horizontalForm() {
    return ListView(
      children: [
        MyFiles(typeOfTheme: 1),
        const SizedBox(height: 16),
        StarageDetails(adminDashboard: widget.adminDashboard),
/*        const SizedBox(height: 16),
        const DashboardColumnSpacing(),
        const SizedBox()*/
      ],
    );
  }

  Widget _verticalForm() {
    return ListView(
      children: [
        Row(
          children: [
            SizedBox(
                width: MediaQuery.of(context).size.width * 0.4,
                child: MyFiles(typeOfTheme: 2)),
            const SizedBox(width: 48),
            Expanded(
                child: StarageDetails(adminDashboard: widget.adminDashboard)),
          ],
        ),
      ],
    );
  }

  @override
  void initState() {
    debugPrint('AppSettings.userType');
    print(AppSettings.userType);
    daysInMonth = DateTimeRange(
            start: DateTime(DateTime.now().year, DateTime.now().month),
            end: DateTime(DateTime.now().year, DateTime.now().month + 1))
        .duration
        .inDays;
    _transformationController = TransformationController();
    demoMyData[0].numOfTot = AppSettings.userType == 2
        ? widget.adminDashboard?.apartmentsCount ?? 0
        : widget.adminDashboard?.buildingsCount ?? 0;
    demoMyData[0].percentage = 100;
    demoMyData[1].numOfTot = widget.adminDashboard?.electricityMeterCount ?? 0;
    demoMyData[2].numOfTot = widget.adminDashboard?.waterMeterCount ?? 0;
    demoMyData[3].numOfTot = widget.adminDashboard?.gasMetersCount ?? 0;
    demoMyData[1].percentage =
        (((widget.adminDashboard?.electricityConsumptionSum ?? 1) /
                    ((widget.adminDashboard?.electricityDailyBenchmark ?? 1) *
                        daysInMonth *
                        ((widget.adminDashboard?.electricityMeterCount ?? 1) ==
                                0
                            ? 1
                            : (widget.adminDashboard?.electricityMeterCount ??
                                1)))) *
                100)
            .round();
    demoMyData[2].percentage =
        (((widget.adminDashboard?.waterConsumptionSum ?? 1) /
                    ((widget.adminDashboard?.waterDailyBenchmark ?? 1) *
                        daysInMonth *
                        ((widget.adminDashboard?.waterMeterCount ?? 1) == 0
                            ? 1
                            : (widget.adminDashboard?.waterMeterCount ?? 1)))) *
                100)
            .round();
    demoMyData[3].percentage =
        (((widget.adminDashboard?.gasConsumptionSum ?? 1) /
                    ((widget.adminDashboard?.gasDailyBenchmark ?? 1) *
                        daysInMonth *
                        ((widget.adminDashboard?.gasMetersCount ?? 1) == 0
                            ? 1
                            : (widget.adminDashboard?.gasMetersCount ?? 1)))) *
                100)
            .round();
    super.initState();
  }
}
