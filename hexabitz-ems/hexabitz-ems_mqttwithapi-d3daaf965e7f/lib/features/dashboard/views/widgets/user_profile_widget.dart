import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/features/dashboard/views/widgets/change_password/change_password_overlay.dart';
import 'package:ems/features/dashboard/views/widgets/change_user_credentials/change_credentials_overlay.dart';
import 'package:material_ui/material_ui.dart';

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
    final text = Theme.of(context).textTheme;
    final client = AppSettings.clientModel!;
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  EmsEntrance(
                    delay: const Duration(milliseconds: 100),
                    scale: 0.7,
                    offset: Offset.zero,
                    child: Container(
                      height: 76,
                      width: 76,
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [EmsColors.brand, EmsColors.indigo],
                        ),
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        padding: const EdgeInsets.all(14),
                        child: Image.asset('assets/images/user_avatar.png'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: EmsEntrance(
                      index: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(client.username!, style: text.displaySmall),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 2),
                            decoration: BoxDecoration(
                              color: EmsColors.brandSoft,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              userRoles[client.userRole!]!,
                              style: text.labelMedium
                                  ?.copyWith(color: EmsColors.brandDeep),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              EmsEntrance(
                index: 3,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: EmsColors.surfaceSunk,
                    borderRadius: BorderRadius.circular(EmsRadius.md),
                    border: Border.all(color: EmsColors.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${StringsManager.first_name_with_two_dots.tr()} ${client.firstName!}',
                        style: text.bodyLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${StringsManager.last_name_with_two_dots.tr()} ${client.lastName!}',
                        style: text.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              EmsEntrance(
                index: 4,
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        showCredentialsOverlay(context);
                      },
                      icon: const Icon(Icons.manage_accounts_outlined, size: 18),
                      label: Text(StringsManager.edit_user.tr()),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        showChangePasswordOverlay(context);
                      },
                      icon: const Icon(Icons.lock_reset_rounded, size: 18),
                      label: Text(StringsManager.change_password.tr()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        PositionedDirectional(
          top: 8,
          end: 8,
          child: IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }
}
