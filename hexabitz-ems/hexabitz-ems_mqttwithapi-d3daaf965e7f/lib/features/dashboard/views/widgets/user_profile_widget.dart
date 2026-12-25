import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/features/dashboard/views/widgets/change_password/change_password_overlay.dart';
import 'package:ems/features/dashboard/views/widgets/change_user_credentials/change_credentials_overlay.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../../../core/strings_manager/strings_manager.dart';

class UserProfileWidget extends StatefulWidget {
  const UserProfileWidget({Key? key}) : super(key: key);

  @override
  State<UserProfileWidget> createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  Map<int, String> userRoles = {
    0: StringsManager.undefined.tr(),
    1: StringsManager.admin.tr(),
    2: StringsManager.operator.tr(),
    3: StringsManager.owner.tr(),
    4: StringsManager.renter.tr()
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: Card(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 20, bottom: 10),
              child: SizedBox(
                height: 100,
                width: 100,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    //color: Colors.white,
                    shape: BoxShape.circle,
                    color: AppColors.backgroundColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: SizedBox(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          //color: Colors.white,
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Image.asset(
                            'assets/images/user_avatar.png',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: VerticalDivider(
                color: Colors.black12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 200,
                    child: Row(
                      children: [
                        SizedBox(
                          child: Text(
                            AppSettings.clientModel!.username! + '-',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              height: 1,
                              color: Colors.blue[200],
                            ),
                          ),
                        ),
                        Text(
                          userRoles[AppSettings.clientModel!.userRole!]!,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            height: 1,
                            color: Colors.black38,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Text(
                      '${StringsManager.first_name_with_two_dots.tr()} ${AppSettings.clientModel!.firstName!}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        height: 1,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Text(
                      '${StringsManager.last_name_with_two_dots.tr()} ${AppSettings.clientModel!.lastName!}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        height: 1,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            showCredentialsOverlay(context);
                          },
                          child: Text(
                            StringsManager.edit_user.tr(),
                            style: TextStyle(
                                color: Colors.blue[200], fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                              side: BorderSide(color: Colors.blue[200]!),
                              elevation: 0,
                              backgroundColor: Colors.white),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            showChangePasswordOverlay(context);
                          },
                          child: Text(
                            StringsManager.change_password.tr(),
                            style: TextStyle(
                                color: Colors.blue[200], fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                              side: BorderSide(color: Colors.blue[200]!),
                              elevation: 0,
                              backgroundColor: Colors.white),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            Expanded(child: SizedBox()),
            SizedBox(
              height: 40,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  //color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 5, left: 20),
                  child: IconButton(
                    splashRadius: 20.0,
                    //alignment: Alignment.centerRight,
                    icon: const Icon(Icons.close),
                    color: Colors.blue[200],
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
