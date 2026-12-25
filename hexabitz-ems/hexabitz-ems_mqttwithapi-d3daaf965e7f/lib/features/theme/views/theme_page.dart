import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/strings_manager/strings_manager.dart';
import '../../../core/ui_helpers/platform.dart';

class ThemePage extends StatefulWidget {
  ThemePage({Key? key}) : super(key: key);
  int? numOfThemeAdmin;
  int? numOfThemeUser;
  int? numOfFormTheme;

  @override
  State<ThemePage> createState() => _ThemePageState();
}

class _ThemePageState extends State<ThemePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dividerColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.themes.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      drawer: const SideMenu(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _adminThemes(),
            _userThemes(),
            // _formTheme(),
          ],
        ),
      ),
    );
  }

  Widget _adminThemes() {
    return Consumer<ThemeChart>(builder: (context, themeChart, child) {
      switch (themeChart.adminThemes) {
        case "theme1":
          widget.numOfThemeAdmin = 1;
          break;
        case "theme2":
          widget.numOfThemeAdmin = 2;
          break;
        case "theme3":
          widget.numOfThemeAdmin = 3;
      }
      return Center(
        child: Card(
          margin: Responsive.isMobile(context)
              ? EdgeInsets.all(8.0)
              : EdgeInsets.all(16.0),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 10,
          color: const Color(0xFFF5F5F5),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                width: 2,
                color: AppColors.accentColor,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StringsManager.information_section_themes.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.slidMenuBackgroundColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 28,
                  ),
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 24,
                  direction: Responsive.isMobile(context)
                      ? Axis.vertical
                      : Axis.horizontal,
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfThemeAdmin = 1;
                          StorageService().write("Admin_Theme", "theme1");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0),
                        height: Responsive.isMobile(context) ? 150 : 300,
                        width: Responsive.isMobile(context)
                            ? MediaQuery.of(context).size.width * 0.9
                            : 650,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: (widget.numOfThemeAdmin == 2)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/admin_theme01.png",
                          fit: CurrentPlatform.isMobile()
                              ? BoxFit.fill
                              : BoxFit.contain,
                        )),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfThemeAdmin = 2;
                          StorageService().write("Admin_Theme", "theme2");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0),
                        height: Responsive.isMobile(context) ? 150 : 300,
                        width: Responsive.isMobile(context)
                            ? MediaQuery.of(context).size.width * 0.9
                            : 650,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: (widget.numOfThemeAdmin == 2)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/admin_theme02.png",
                          fit: CurrentPlatform.isMobile()
                              ? BoxFit.fill
                              : BoxFit.contain,
                        )),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfThemeAdmin = 3;
                          StorageService().write("Admin_Theme", "theme3");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0),
                        height: Responsive.isMobile(context) ? 150 : 300,
                        width: Responsive.isMobile(context)
                            ? MediaQuery.of(context).size.width * 0.9
                            : 650,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: (widget.numOfThemeAdmin == 3)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/admin_theme03.png",
                          fit: CurrentPlatform.isMobile()
                              ? BoxFit.fill
                              : BoxFit.contain,
                        )),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _userThemes() {
    return Consumer<ThemeChart>(builder: (context, themeChart, child) {
      switch (themeChart.usersThemes) {
        case "theme1":
          widget.numOfThemeUser = 1;
          break;
        case "theme2":
          widget.numOfThemeUser = 2;
          break;
      }
      return Center(
        child: Card(
          margin: Responsive.isMobile(context)
              ? EdgeInsets.all(8.0)
              : EdgeInsets.all(16.0),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 10,
          color: const Color(0xFFF5F5F5),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                width: 2,
                color: AppColors.accentColor,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              children: [
                Text(
                  StringsManager.meters_details_section_themes.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.slidMenuBackgroundColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 24,
                  direction: Responsive.isMobile(context)
                      ? Axis.vertical
                      : Axis.horizontal,
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfThemeUser = 1;
                          StorageService().write("Users_Theme", "theme1");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0),
                        height: Responsive.isMobile(context) ? 150 : 300,
                        width: Responsive.isMobile(context)
                            ? MediaQuery.of(context).size.width * 0.9
                            : 650,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: (widget.numOfThemeUser == 1)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/admin_theme01.png",
                          fit: CurrentPlatform.isMobile()
                              ? BoxFit.fill
                              : BoxFit.contain,
                        )),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfThemeUser = 2;
                          StorageService().write("Users_Theme", "theme2");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0),
                        height: Responsive.isMobile(context) ? 150 : 300,
                        width: Responsive.isMobile(context)
                            ? MediaQuery.of(context).size.width * 0.9
                            : 650,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: (widget.numOfThemeUser == 2)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/user_theme02.png",
                          fit: CurrentPlatform.isMobile()
                              ? BoxFit.fill
                              : BoxFit.contain,
                        )),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

/*  Widget _formTheme() {
    return Consumer<ThemeChart>(builder: (context, themeChart, child) {
      switch (themeChart.formThemes) {
        case "Horizontal":
          widget.numOfFormTheme = 1;
          break;
        case "Vertical":
          widget.numOfFormTheme = 2;
          break;
      }
      return Center(
        child: Card(
          margin: EdgeInsets.all(16.0.h),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 10,
          color: const Color(0xFFF5F5F5),
          child: Container(
            padding: EdgeInsets.all(8.0.h),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                width: 2.h,
                color: AppColors.accentColor,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Form Theme",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.slidMenuBackgroundColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                  ),
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 24.h,
                  direction: Responsive.isMobile(context)
                      ? Axis.vertical
                      : Axis.horizontal,
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfFormTheme = 1;
                          StorageService().write("Form_Theme", "Horizontal");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0.h),
                        height: Responsive.isMobile(context) ? 150.h : 200.h,
                        width: Responsive.isMobile(context) ? 250.h : 350.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5.h,
                            color: (widget.numOfFormTheme == 1)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/admin_theme01.PNG",
                          fit: BoxFit.cover,
                        )),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          widget.numOfFormTheme = 2;
                          StorageService().write("Form_Theme", "Vertical");
                        });
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                      },
                      child: Container(
                        margin: EdgeInsets.all(8.0.h),
                        height: Responsive.isMobile(context) ? 150.h : 200.h,
                        width: Responsive.isMobile(context) ? 250.h : 350.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5.h,
                            color: (widget.numOfFormTheme == 2)
                                ? AppColors.errorLight
                                : Colors.transparent,
                          ),
                        ),
                        child: ClipRRect(
                            child: Image.asset(
                          "assets/images/Form_theme02.PNG",
                          fit: BoxFit.cover,
                        )),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }*/
}
