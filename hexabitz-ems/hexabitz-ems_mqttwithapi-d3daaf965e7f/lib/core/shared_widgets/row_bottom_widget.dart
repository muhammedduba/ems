import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:flutter/material.dart';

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
      padding: const EdgeInsets.only(right: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
            child:  Text(StringsManager.ok.tr(),
                style: TextStyle(color: Colors.white, fontSize: 18)),
            onPressed: () {
              widget.addFunction();
            },
          ),
          const SizedBox(
            width: 5,
          ),
          ElevatedButton(
            child:  Text(StringsManager.cancel.tr(),
                style: TextStyle(color: Colors.white, fontSize: 18)),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
