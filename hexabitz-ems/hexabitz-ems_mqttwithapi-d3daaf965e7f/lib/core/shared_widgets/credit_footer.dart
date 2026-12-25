import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreditFooter extends StatefulWidget {
  const CreditFooter({Key? key}) : super(key: key);

  @override
  State<CreditFooter> createState() => _CreditFooterState();
}

class _CreditFooterState extends State<CreditFooter> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Hexabitz Inc. © ${DateTime.now().year} ${StringsManager.all_rights_reserved.tr()}',
                style: TextStyle(
                    fontSize: Responsive.isDesktop(context)
                        ? 14
                        : Responsive.isTablet(context)
                            ? 12
                            : 10),
              ),
              Text('ECOBUILD ${StringsManager.energy_management_system.tr()}',
                  style: TextStyle(
                      fontSize: Responsive.isDesktop(context)
                          ? 14
                          : Responsive.isTablet(context)
                              ? 12
                              : 10))
            ],
          ),
        ),
      ),
    );
  }
}
