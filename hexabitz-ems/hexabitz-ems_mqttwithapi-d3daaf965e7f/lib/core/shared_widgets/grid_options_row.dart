import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:flutter/material.dart';

import '../../features/adminstration/models/permissions_model.dart';

class GridOptionsRow extends StatefulWidget {
  GridOptionsRow(
      {required this.pageName,
      required this.rowIndex,
      required this.deleteRow,
      required this.editRow,
      required this.resetRow,
      required this.content});
  String pageName;
  int rowIndex;
  Function editRow;
  Function resetRow;
  Function deleteRow;
  Content? content;
  @override
  State<GridOptionsRow> createState() => _GridOptionsRowState();
}

class _GridOptionsRowState extends State<GridOptionsRow> {
  final GlobalKey<TooltipState> editTooltipkey = new GlobalKey<TooltipState>();
  final GlobalKey<TooltipState> deleteTooltipkey =
      new GlobalKey<TooltipState>();
  final GlobalKey<TooltipState> resetTooltipkey = new GlobalKey<TooltipState>();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Tooltip(
            key: editTooltipkey,
            message: '${StringsManager.edit.tr()} ${widget.pageName}',
            triggerMode: TooltipTriggerMode.manual,
            child: IconButton(
                color: Colors.green.shade600,
                visualDensity: VisualDensity.compact,
                onPressed: (widget.content?.canEdit ?? false)
                    ? () {
                        widget.editRow(widget.rowIndex);
                      }
                    : null,
                icon: Icon(
                  Icons.edit,
                )),
          ),
          if (widget.pageName == StringsManager.interface.tr())
            Tooltip(
              key: deleteTooltipkey,
              message: '${StringsManager.reset.tr()} ${widget.pageName}',
              triggerMode: TooltipTriggerMode.manual,
              child: IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    widget.resetRow(widget.rowIndex);
                  },
                  color: Colors.blue.shade600,
                  icon: Icon(
                    Icons.settings_backup_restore,
                  )),
            ),
          Tooltip(
            key: resetTooltipkey,
            message: '${StringsManager.delete.tr()} ${widget.pageName}',
            triggerMode: TooltipTriggerMode.manual,
            child: IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: (widget.content?.canDelete ?? false)
                    ? () {
                        widget.deleteRow(widget.rowIndex);
                      }
                    : null,
                color: Colors.red.shade600,
                icon: Icon(
                  Icons.delete_forever,
                )),
          ),
        ],
      ),
    );
  }
}
