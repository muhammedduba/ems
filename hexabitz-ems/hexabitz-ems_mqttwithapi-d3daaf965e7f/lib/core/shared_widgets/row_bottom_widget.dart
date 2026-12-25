import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';

class RowButtomWidget extends StatefulWidget {
  const RowButtomWidget({
    required this.addFunction,
  });
  final Function addFunction;
  @override
  State<RowButtomWidget> createState() => _RowButtomWidgetState();
}

class _RowButtomWidgetState extends State<RowButtomWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 4.0, top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
            child: Text(StringsManager.cancel.tr()),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(width: 10),
          FilledButton.icon(
            icon: const Icon(Icons.check_rounded, size: 18),
            label: Text(StringsManager.ok.tr()),
            onPressed: () {
              widget.addFunction();
            },
          ),
        ],
      ),
    );
  }
}
