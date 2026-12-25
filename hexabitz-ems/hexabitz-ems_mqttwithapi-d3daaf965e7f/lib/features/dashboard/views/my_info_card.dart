
import 'package:auto_size_text/auto_size_text.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/dashboard/models/MyData.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/ui_helpers/platform.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeChart>(builder: (context, themeChart, child) {
      if (themeChart.adminThemes == "theme1") {
        return MyInfoCard01(
          cardInfo: cardInfo,
        );
      }
      if (themeChart.adminThemes == "theme2") {
        return MyInfoCard02(
          cardInfo: cardInfo,
        );
      }
      if (themeChart.adminThemes == "theme3") {
        return MyInfoCard03(
          cardInfo: cardInfo,
        );
      }
      return const SizedBox();
    });
  }
}

//1 main
class MyInfoCard01 extends StatelessWidget {
  const MyInfoCard01({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardInfo.backgroundColor,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Flex(
          direction: Axis.vertical,
          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              fit: FlexFit.loose,
              flex: 10,
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: cardInfo.color!.withOpacity(0.1),
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  child: SvgPicture.asset(
                    cardInfo.svgSrc!,
                    color: cardInfo.color,
                  ),
                ),
              ),
            ),
            Flexible(
              fit: FlexFit.loose,
              flex: 10,
              child: Text(
                cardInfo.title!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      fontSize: (CurrentPlatform.isMobile()) ? 12 : 18,
                      color: AppColors.white,
                    ),
              ),
            ),
            Flexible(
              fit: FlexFit.loose,
              flex: 35,
              child: Center(
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  padding: const EdgeInsets.only(
                      top: 16, left: 16, right: 16, bottom: 16),
                  child: Text(
                    cardInfo.numOfTot.toString(),
                    style: Theme.of(context)
                        .textTheme
                        .displayLarge!
                        .copyWith(color: AppColors.white),
                  ),
                ),
              ),
            ),
            Flexible(
              fit: FlexFit.loose,
              flex: 10,
              child: Container(
                padding: const EdgeInsets.only(bottom: 16),
                //alignment: Alignment.bottomCenter,
                child: ProgressLine(
                  color: cardInfo.color,
                  percentage: cardInfo.percentage,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProgressLine extends StatelessWidget {
  const ProgressLine({
    Key? key,
    this.color = const Color(0xFF0AC0EE),
    required this.percentage,
  }) : super(key: key);

  final Color? color;
  final int? percentage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 5,
          decoration: BoxDecoration(
            color: color!.withOpacity(0.1),
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) => Container(
            width: constraints.maxWidth * (percentage! / 100),
            height: 5,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
          ),
        ),
      ],
    );
  }
}

//circle theme
class MyInfoCard02 extends StatelessWidget {
  const MyInfoCard02({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: [
        Container(
          padding: EdgeInsets.all(8.h),
          // height: 100.h,
          // width: 100.h,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: SvgPicture.asset(
            cardInfo.svgSrc!,
            color: cardInfo.backgroundColor,
            // fit: BoxFit.cover,
            width: (MediaQuery.of(context).size.width * 0.2).w,
            height: (MediaQuery.of(context).size.width * 0.2).h,
          ),
        ),
        Container(
          padding: EdgeInsets.all(10.0.h),
          decoration: const BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),
          child: Text(
            cardInfo.numOfTot.toString(),
            style: Theme.of(context)
                .textTheme
                .displayLarge!
                .copyWith(color: Colors.white, fontSize: 24.sp),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class MyInfoCard03 extends StatelessWidget {
  const MyInfoCard03({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return GridTile(
      child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            cardInfo.backgroundGif,
            fit: BoxFit.cover,
          )),
      footer: Container(
        width: double.infinity,
        color: Colors.black54,
        child: Column(
          children: [
            AutoSizeText(
              cardInfo.title!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.displaySmall!.copyWith(
                    fontSize: Responsive.isMobile(context)
                        ? 8.sp
                        : Responsive.isTablet(context)
                            ? 12.sp
                            : 16.sp,
                    color: AppColors.white,
                  ),
            ),
            AutoSizeText(
              cardInfo.numOfTot.toString(),
              style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    color: AppColors.white,
                    fontSize: Responsive.isMobile(context)
                        ? 8.sp
                        : Responsive.isTablet(context)
                            ? 12.sp
                            : 16.sp,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
 Container(
        margin: EdgeInsets.all(16.0.h),
        decoration: BoxDecoration(
          color: cardInfo.backgroundColor,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 8.0,
              spreadRadius: 2.0,
              offset: Offset(4.0, 2.0), // shadow direction: bottom right
            )
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(8.0.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                fit: FlexFit.loose,
                child: Container(
                  padding: EdgeInsets.all(8.h),
                  height: 42.h,
                  width: 42.h,
                  decoration: BoxDecoration(
                    color: cardInfo.color!.withOpacity(0.1),
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  child: SvgPicture.asset(
                    cardInfo.svgSrc!,
                    color: cardInfo.color,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Flexible(
                fit: FlexFit.loose,
                child: SizedBox(
                  height: Responsive.isMobile(context)
                      ? 4.h
                      : Responsive.isTablet(context)
                          ? 16.h
                          : 24.h,
                ),
              ),
              // Flexible(
              //   fit: FlexFit.loose,
              //   child: Padding(
              //     padding: EdgeInsets.only(left: 2.0.h, right: 2.0.h),
              //     child: AutoSizeText(
              //       cardInfo.title!,
              //       maxLines: 1,
              //       overflow: TextOverflow.ellipsis,
              //       style: Theme.of(context).textTheme.displaySmall!.copyWith(
              //             fontSize: Responsive.isMobile(context)
              //                 ? 14.sp
              //                 : Responsive.isTablet(context)
              //                     ? 24.sp
              //                     : 16.sp,
              //             color: AppColors.white,
              //           ),
              //     ),
              //   ),
              // ),
              Flexible(
                fit: FlexFit.loose,
                child: Container(
                  margin: EdgeInsets.all(8.0.h),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: Center(
                    child: AutoSizeText(
                      cardInfo.numOfTot.toString(),
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                            color: AppColors.white,
                            fontSize: Responsive.isMobile(context)
                                ? 14.sp
                                : Responsive.isTablet(context)
                                    ? 24.sp
                                    : 16.sp,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ))
 */
