import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import '../statics/statics.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RoleModel? roleModel;
    List<RoleModel>? roleModels =
        BlocProvider.of<PermissionBloc>(context).rolesModelBloc?.result;
    if (AppSettings.userType != 1) {
      if (roleModels?.isNotEmpty ?? false)
        roleModel = roleModels?.firstWhere(
                (element) => element.roleId == AppSettings.userType) ??
            RoleModel();
      else {
        roleModel = RoleModel(
          contents: ContentRoles.content,
        );
      }
    } else {
      roleModel = RoleModel();
    }

    return Drawer(
      // key: context.read<MenuController>().scaffoldKey,
      backgroundColor: AppColors.slidMenuBackgroundColor,
      child: ListView(
        children: [
          Container(
            decoration:
                BoxDecoration(color: AppColors.slidMenuBarBackgroundColor),
            child: DrawerHeader(
              child: SvgPicture.asset(
                'assets/images/svg/eco_build_Logo.svg',
                color: const Color.fromARGB(255, 255, 255, 255),
              ), // Image.asset("assets/images/eco_build_logo.png"),
            ),
          ),
          //Dashbord
          DrawerListTile(
            gap: 16,
            title: StringsManager.dashboard.tr(),
            svgSrc: "assets/icons/menu_dashbord.svg",
            press: () => selectedItem(context, 0),
          ),
          //Consumption
          if ((roleModel.contents
                  ?.firstWhere(
                      (element) => element.contentName == "Consumption")
                  .canView) ??
              true)
            DrawerListTile(
              gap: 16,
              title: StringsManager.consumption.tr(),
              svgSrc: "assets/icons/menu_consumption.svg",
              press: () => selectedItem(context, 1),
            ),
          //Analysis
          if ((roleModel.contents
                  ?.firstWhere((element) => element.contentName == "Analysis")
                  .canView) ??
              true)
            DrawerListTile(
              gap: 16,
              title: StringsManager.analysis.tr(),
              svgSrc: "assets/icons/menu_analysis.svg",
              press: () => selectedItem(context, 2),
            ),
          //Zoning Diagram
          if (AppSettings.userType == 1 || AppSettings.userType == 2)
            DrawerListTile(
              gap: 16,
              title: StringsManager.zoning_diagram.tr(),
              svgSrc: "assets/icons/menu_meter.svg",
              press: () => selectedItem(context, 3),
            ),
          //Settings
          if ((roleModel.contents
                  ?.firstWhere((element) => element.contentName == "Settings")
                  .canView) ??
              true)
            DrawerListTile(
              gap: 16,
              title: StringsManager.settings.tr(),
              svgSrc: "assets/icons/menu_setting.svg",
              press: () => selectedItem(context, 4),
            ),
          //Zoning
          if (((roleModel.contents
                      ?.firstWhere((element) => element.contentName == "Cities")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "Buildings")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "CommonLocations")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere((element) => element.contentName == "Floors")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "Sections")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "Apartments")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere((element) => element.contentName == "MDBs")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere((element) => element.contentName == "SMDBs")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere((element) => element.contentName == "DBs")
                      .canView) ??
                  true))
            DrawerExpansionTile(
              title: StringsManager.zoning.tr(),
              svgSrc: "assets/icons/menu_zoning.svg",
              children: [
                //city
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "Cities")
                        .canView) ??
                    true)
                  DrawerListTile(
                    gap: 24,
                    title: StringsManager.city.tr(),
                    svgSrc: "assets/icons/menu_zoning.svg",
                    press: () => selectedItem(context, 5),
                  ),
                //building
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "Buildings")
                        .canView) ??
                    true)
                  DrawerListTile(
                    gap: 24,
                    title: StringsManager.building.tr(),
                    svgSrc: "assets/icons/menu_zoning.svg",
                    press: () => selectedItem(context, 6),
                  ),
                //common location
                if ((roleModel.contents
                        ?.firstWhere((element) =>
                            element.contentName == "CommonLocations")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.common_location.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 7)),
                //floor
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "Floors")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.floor.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 8)),
                //section
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "Sections")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.section.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 9)),
                //apartment
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "Apartments")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.apartment.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 10)),

                if ((roleModel.contents
                        ?.firstWhere((element) => element.contentName == "MDBs")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.mdb_name.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 11)),
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "SMDBs")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.smdb.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 12)),
                if ((roleModel.contents
                        ?.firstWhere((element) => element.contentName == "DBs")
                        .canView) ??
                    true)
                  DrawerListTile(
                      gap: 24,
                      title: StringsManager.db.tr(),
                      svgSrc: "assets/icons/menu_zoning.svg",
                      press: () => selectedItem(context, 13)),
              ],
            ),
          //Meter
          DrawerExpansionTile(
            title: StringsManager.meter.tr(),
            svgSrc: "assets/icons/menu_meter.svg",
            children: [
              //meter
              if ((roleModel.contents
                      ?.firstWhere((element) => element.contentName == "Meters")
                      .canView) ??
                  true)
                DrawerListTile(
                  gap: 24,
                  title: StringsManager.meter.tr(),
                  svgSrc: "assets/icons/menu_meter.svg",
                  press: () => selectedItem(context, 14),
                ),
              //meter type
              if ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "MeterTypes")
                      .canView) ??
                  true)
                DrawerListTile(
                  gap: 24,
                  title: StringsManager.meter_type.tr(),
                  svgSrc: "assets/icons/menu_meter.svg",
                  press: () => selectedItem(context, 15),
                ),
              //interfaceR
              if ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "Interfaces")
                      .canView) ??
                  true)
                DrawerListTile(
                  gap: 24,
                  title: StringsManager.interface.tr(),
                  svgSrc: "assets/icons/menu_meter.svg",
                  press: () => selectedItem(context, 16),
                ),
              //readings
              if (AppSettings.userType == 1 || AppSettings.userType == 2)
                DrawerListTile(
                  gap: 24,
                  title: StringsManager.readings.tr(),
                  svgSrc: "assets/icons/menu_meter.svg",
                  press: () => selectedItem(context, 17),
                ),
            ],
          ),
          //Tag
          if ((roleModel.contents
                  ?.firstWhere((element) => element.contentName == "Tags")
                  .canView) ??
              true)
            DrawerListTile(
              gap: 24,
              title: StringsManager.tag.tr(),
              svgSrc: "assets/icons/menu_meter.svg",
              press: () => selectedItem(context, 18),
            ),
          //Parameter
          if (((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "Parameters")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "ParameterGroups")
                      .canView) ??
                  true) ||
              ((roleModel.contents
                      ?.firstWhere(
                          (element) => element.contentName == "ParameterUnits")
                      .canView) ??
                  true))
            DrawerExpansionTile(
              title: StringsManager.parameter.tr(),
              svgSrc: "assets/icons/menu_parameter.svg",
              children: [
                //parameter
                if ((roleModel.contents
                        ?.firstWhere(
                            (element) => element.contentName == "Parameters")
                        .canView) ??
                    true)
                  DrawerListTile(
                    gap: 24,
                    title: StringsManager.parameter.tr(),
                    svgSrc: "assets/icons/menu_parameter.svg",
                    press: () => selectedItem(context, 19),
                  ),
                //parameter group
                if ((roleModel.contents
                        ?.firstWhere((element) =>
                            element.contentName == "ParameterGroups")
                        .canView) ??
                    true)
                  DrawerListTile(
                    gap: 24,
                    title: StringsManager.parameter_group.tr(),
                    svgSrc: "assets/icons/menu_parameter.svg",
                    press: () => selectedItem(context, 20),
                  ),
                //parameter unit
                if ((roleModel.contents
                        ?.firstWhere((element) =>
                            element.contentName == "ParameterUnits")
                        .canView) ??
                    true)
                  DrawerListTile(
                    gap: 24,
                    title: StringsManager.parameter_unit.tr(),
                    svgSrc: "assets/icons/menu_parameter.svg",
                    press: () => selectedItem(context, 21),
                  ),
              ],
            ),
          //reporting

          DrawerExpansionTile(
            title: StringsManager.reporting.tr(),
            svgSrc: "assets/icons/menu_reporting.svg",
            children: [
              //history
              //if (CurrentPlatform.isDesktop())
              // if (!kIsWeb)
              DrawerListTile(
                gap: 24,
                title: StringsManager.history.tr(),
                svgSrc: "assets/icons/menu_meter.svg",
                press: () => selectedItem(context, 22),
              ),
              //report settings
              if (!kIsWeb)
                DrawerListTile(
                  gap: 24,
                  title: StringsManager.report_settings.tr(),
                  svgSrc: "assets/icons/menu_meter.svg",
                  press: () => selectedItem(context, 23),
                ),
              //current report
              DrawerListTile(
                gap: 24,
                title: StringsManager.current_report.tr(),
                svgSrc: "assets/icons/menu_meter.svg",
                press: () => selectedItem(context, 24),
              ),
            ],
          ),
          //adminstration

          if ((roleModel.contents
                  ?.firstWhere((element) => element.contentName == "Users")
                  .canView) ??
              true)
            DrawerExpansionTile(
              title: StringsManager.administration.tr(),
              svgSrc: "assets/icons/menu_theme.svg",
              children: [
                //profile
                // DrawerListTile(
                //   gap: 24,
                //   title: "Profile",
                //   svgSrc: "assets/icons/menu_profile.svg",
                //   press: () => selectedItem(context, 25),
                // ),
                //users
                DrawerListTile(
                  gap: 24,
                  title: StringsManager.users.tr(),
                  svgSrc: "assets/icons/menu_meter.svg",
                  press: () => selectedItem(context, 26),
                ),
                //Permissions
                if (AppSettings.userType == 1)
                  DrawerListTile(
                    gap: 24,
                    title: StringsManager.permissions.tr(),
                    svgSrc: "assets/icons/menu_meter.svg",
                    press: () => selectedItem(context, 27),
                  ),
              ],
            ),
          //theme
          DrawerListTile(
            gap: 16,
            title: StringsManager.themes.tr(),
            svgSrc: "assets/icons/menu_theme.svg",
            press: () => selectedItem(context, 28),
          ),
          //profile
/*          DrawerListTile(
            gap: 16,
            title: "Profile",
            svgSrc: "assets/icons/menu_profile.svg",
            press: () {*/ /*29*/ /*},
          ),*/
          //Notifications
          if ((roleModel.contents
                  ?.firstWhere((element) => element.contentName == "Alerts")
                  .canView) ??
              true)
            DrawerListTile(
              gap: 16,
              title: StringsManager.notifications.tr(),
              svgSrc: "assets/icons/notification.svg",
              press: () => selectedItem(context, 30),
            ),
          DrawerListTile(
            gap: 16,
            title: StringsManager.about.tr(),
            svgSrc: "assets/icons/about.svg",
            press: () => selectedItem(context, 31),
          ),
          //Logout
          DrawerListTile(
            gap: 16,
            title: StringsManager.log_out.tr(),
            svgSrc: "assets/icons/logout.svg",
            press: () => selectedItem(context, 32),
          ),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    // For selecting those three line once press "Command+D"
    required this.title,
    required this.svgSrc,
    required this.press,
    required this.gap,
  }) : super(key: key);

  final String title, svgSrc;
  final double gap;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      horizontalTitleGap: gap,
      leading: SvgPicture.asset(
        svgSrc,
        color: const Color.fromARGB(255, 240, 255, 250),
        height: 16,
      ),
      title: Text(
        title,
        style: const TextStyle(color: Color.fromARGB(255, 240, 255, 250)),
      ),
    );
  }
}

class DrawerExpansionTile extends StatelessWidget {
  const DrawerExpansionTile({
    Key? key,
    // For selecting those three line once press "Command+D"
    required this.title,
    required this.svgSrc,
    required this.children,
  }) : super(key: key);

  final String title, svgSrc;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      iconColor: const Color.fromARGB(255, 240, 255, 250),
      collapsedIconColor: const Color.fromARGB(255, 240, 255, 250),
      leading: SvgPicture.asset(
        svgSrc,
        color: const Color.fromARGB(255, 240, 255, 250),
        height: 16,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Color.fromARGB(255, 240, 255, 250),
        ),
      ),
      children: children,
    );
  }
}

void selectedItem(BuildContext context, int index) {
  Navigator.of(context).pop();
  switch (index) {
    case 0:
      // globletheme = 0;
      Navigator.of(context).pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
      break;
    case 1:
      // globletheme = 1;
      Navigator.of(context).pushReplacementNamed(AppRoutes.CONSUMPTIONS_PAGE);
      break;
    case 2:
      //  globletheme = 2;
      Navigator.of(context).pushReplacementNamed(AppRoutes.ANALYSIS_PAGE);
      break;
    case 3:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.ZONING_DIAGRAM_ROUTE);
      break;
    case 4:
      Navigator.of(context).pushReplacementNamed(AppRoutes.SETTINGS_PAGE);
      break;
    case 5:
      Navigator.of(context).pushReplacementNamed(AppRoutes.ZONING_CITY_ROUTE);
      break;
    case 6:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.ZONING_BUILDING_ROUTE);
      break;
    case 7:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.ZONING_COMMON_LOCATION_ROUTE);
      break;
    case 8:
      Navigator.of(context).pushReplacementNamed(AppRoutes.ZONING_FLOOR_ROUTE);
      break;
    case 9:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.ZONING_SECTION_ROUTE);
      break;
    case 10:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.ZONING_APARTMENT_ROUTE);
      break;
    case 11:
      Navigator.of(context).pushReplacementNamed(AppRoutes.ZONING_MDB_ROUTE);
      break;
    case 12:
      Navigator.of(context).pushReplacementNamed(AppRoutes.ZONING_SMDB_ROUTE);
      break;
    case 13:
      Navigator.of(context).pushReplacementNamed(AppRoutes.ZONING_DB_ROUTE);
      break;
    case 14:
      Navigator.of(context).pushReplacementNamed(AppRoutes.METER_ROUTE);
      break;
    case 15:
      Navigator.of(context).pushReplacementNamed(AppRoutes.METER_TYPE_ROUTE);
      break;
    case 16:
      Navigator.of(context).pushReplacementNamed(AppRoutes.INTERFACE_ROUTE);
      break;
    case 17:
      Navigator.of(context).pushReplacementNamed(AppRoutes.REAGINGS_ROUTE);
      break;
    case 18:
      Navigator.of(context).pushReplacementNamed(AppRoutes.TAG_ROUTE);
      break;
    case 19:
      Navigator.of(context).pushReplacementNamed(AppRoutes.PARAMETER_ROUTE);
      break;
    case 20:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.PARAMETER_GROUP_ROUTE);
      break;
    case 21:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.PARAMETER_UNIT_ROUTE);
      break;
    case 22:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.Reporting_HISTORY_PAGE);
      break;
    case 23:
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.Reporting_SETTINGS_PAGE);
      break;
    case 24:
      Navigator.of(context).pushReplacementNamed(AppRoutes.Current_Report_PAGE);
      break;
    case 25:
      Navigator.of(context).pushReplacementNamed(AppRoutes.PROFILE_PAGE);
      break;
    case 26:
      Navigator.of(context).pushReplacementNamed(AppRoutes.USERS_PAGE);
      break;
    case 28:
      Navigator.of(context).pushReplacementNamed(AppRoutes.THEME_PAGE);
      break;
    case 27:
      Navigator.of(context).pushReplacementNamed(AppRoutes.PERMISSIONS_PAGE);
      break;
    case 30:
      Navigator.of(context).pushReplacementNamed(AppRoutes.Notifications_PAGE);
      break;
    case 32:
      StorageService().remove("token");
      Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.SPLASH_SCREEN_ROUTE, (Route<dynamic> route) => false);
      break;
    case 31:
      Navigator.of(context).pushReplacementNamed(AppRoutes.ABOUT_PAGE);
      break;
  }
}
