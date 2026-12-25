import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_tokens.dart';

class CreditFooter extends StatefulWidget {
  const CreditFooter({Key? key}) : super(key: key);

  @override
  State<CreditFooter> createState() => _CreditFooterState();
}

class _CreditFooterState extends State<CreditFooter> {
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: Responsive.isDesktop(context) ? 12 : 10.5,
          color: EmsColors.faint,
        );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              'Hexabitz Inc. © ${DateTime.now().year} ${StringsManager.all_rights_reserved.tr()}',
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
                'ECOBUILD ${StringsManager.energy_management_system.tr()}',
                overflow: TextOverflow.ellipsis,
                style: style),
          ),
        ],
      ),
    );
  }
}
