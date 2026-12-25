import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MyTotInfo {
  final String? svgSrc, title, title1;
  final String backgroundGif;
  int? numOfTot, percentage;
  final Color? color, color1, color2, backgroundColor;

  MyTotInfo({
    required this.backgroundGif,
    this.svgSrc,
    this.title,
    this.title1,
    this.numOfTot,
    this.percentage,
    this.color,
    this.color1,
    this.color2,
    this.backgroundColor,
  });
}

List demoMyData = [
  MyTotInfo(
    backgroundGif: "assets/gif/b.gif",
    svgSrc: "assets/icons/building1.svg",
    title: AppSettings.userType == 2
        ? "${StringsManager.total_apartments.tr()}"
        : "${StringsManager.total_buildings.tr()}",
    title1: AppSettings.userType == 2
        ? "${StringsManager.total_apartments.tr()}"
        : "${StringsManager.total.tr()}\n\n${StringsManager.apartments.tr()}",
    numOfTot: 20,
    percentage: 20,
    backgroundColor: AppColors.buildingsColor,
    color: AppColors.white,
    //const Color(0xFF448AFF),
    color1: const Color(0xFF5798FD),
    color2: const Color(0xFF448AFF),
  ),
  MyTotInfo(
    backgroundGif: "assets/gif/v.gif",
    svgSrc: "assets/icons/electric-station-svgrepo-com.svg",
    title: "${StringsManager.total_electricty_meters.tr()}",
    title1:
        "${StringsManager.total.tr()}\n${StringsManager.electricity.tr()}\n${StringsManager.meters.tr()}",
    numOfTot: 20,
    percentage: 20,
    backgroundColor: AppColors.electricityColor,
    color: AppColors.white,
    // const Color(0xFFFFA113),
    color1: const Color(0xFFFFAD2F),
    color2: const Color(0xFFFFA113),
  ),
  MyTotInfo(
    backgroundGif: "assets/gif/w.gif",
    svgSrc: "assets/icons/water-tap-svgrepo-com(2).svg",
    title: "${StringsManager.total_water_meters.tr()}",
    title1:
        "${StringsManager.total.tr()}\n${StringsManager.water.tr()}\n${StringsManager.meters.tr()}",
    numOfTot: 20,
    percentage: 20,
    backgroundColor: AppColors.waterColor,
    color: AppColors.white,
    // const Color(0xFFA4CDFF),
    color1: const Color(0xFFA4CDFF),
    color2: const Color(0xFF0057DB),
  ),
  MyTotInfo(
    backgroundGif: "assets/gif/g.gif",
    svgSrc: "assets/icons/fire.svg",
    title: "${StringsManager.total_gas_meters.tr()}",
    title1: "${StringsManager.total.tr()}\nEMS\nDevices",
    numOfTot: 20,
    percentage: 20,
    backgroundColor: AppColors.gasColor,
    color: AppColors.white,
    // const Color(0xFF69F0AE),
    color1: const Color(0xFF77FAB7),
    color2: const Color(0xFF008E49),
  ),
];
