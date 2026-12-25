import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:material_ui/material_ui.dart';

class UserRowButtomWidget extends StatefulWidget {
  const UserRowButtomWidget({
    this.isEdit = false,
    required this.addFunction,
    required this.endOwnerShip,
  });
  final bool isEdit;
  final Function addFunction;
  final Function endOwnerShip;
  @override
  State<UserRowButtomWidget> createState() => _UserRowButtomWidgetState();
}

class _UserRowButtomWidgetState extends State<UserRowButtomWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (widget.isEdit)
          ElevatedButton(
            child: Text(
              StringsManager.end_apartment_ownership.tr(),
              style: TextStyle(
                color: Colors.white,
                fontSize: Responsive.isMobile(context) ? 14 : 18,
              ),
            ),
            onPressed: () {
              widget.endOwnerShip();
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(
                Colors.orangeAccent[400],
              ),
            ),
          ),
        Expanded(child: SizedBox()),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
              child: Text(
                StringsManager.ok.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: Responsive.isMobile(context) ? 14 : 18,
                ),
              ),
              onPressed: () {
                widget.addFunction();
              },
            ),
            const SizedBox(width: 5),
            ElevatedButton(
              child: Text(
                StringsManager.cancel.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: Responsive.isMobile(context) ? 14 : 18,
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ],
    );
  }
}
