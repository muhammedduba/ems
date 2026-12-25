import 'package:ems/core/design/ems_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/simple_text_field.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/strings_manager/strings_manager.dart';

class DefaultIpButton extends StatefulWidget {
  const DefaultIpButton({required this.viewContext});
  final BuildContext viewContext;
  @override
  State<DefaultIpButton> createState() => _DefaultIpButtonState();
}

class _DefaultIpButtonState extends State<DefaultIpButton> {
  late TextEditingController defaultIPController;
  void setParametersFromJson() {}

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    defaultIPController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        _showDialog();
      },
      child: Text(StringsManager.change_default_ip.tr()),
    );
  }

  void _showDialog() {
    showEmsFormDialog(
      widget.viewContext,
      title: StringsManager.change_default_ip.tr(),
      icon: Icons.lan_outlined,
      width: 420,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SimpleTextField(
                textEditingController: defaultIPController,
                isPasswordField: false,
                textLabel: StringsManager.default_ip.tr(),
                hint: '0.0.0.0',
                color: AppColors.appBarColor,
                onChanged: (value) {
                  setState(() {});
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(StringsManager.cancel.tr()),
                  ),
                  const SizedBox(width: 10),
                  FilledButton(
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    child: Text(StringsManager.apply.tr()),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
