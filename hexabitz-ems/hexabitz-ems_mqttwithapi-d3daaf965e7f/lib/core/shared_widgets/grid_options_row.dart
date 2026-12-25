import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        _RowAction(
          tooltipKey: editTooltipkey,
          message: '${StringsManager.edit.tr()} ${widget.pageName}',
          icon: Icons.edit_rounded,
          color: EmsColors.brandDeep,
          onTap: (widget.content?.canEdit ?? false)
              ? () => widget.editRow(widget.rowIndex)
              : null,
        ),
        if (widget.pageName == StringsManager.interface.tr())
          _RowAction(
            tooltipKey: deleteTooltipkey,
            message: '${StringsManager.reset.tr()} ${widget.pageName}',
            icon: Icons.settings_backup_restore_rounded,
            color: EmsColors.indigo,
            onTap: () => widget.resetRow(widget.rowIndex),
          ),
        _RowAction(
          tooltipKey: resetTooltipkey,
          message: '${StringsManager.delete.tr()} ${widget.pageName}',
          icon: Icons.delete_outline_rounded,
          color: EmsColors.danger,
          onTap: (widget.content?.canDelete ?? false)
              ? () => widget.deleteRow(widget.rowIndex)
              : null,
        ),
      ],
    );
  }
}

class _RowAction extends StatefulWidget {
  const _RowAction({
    required this.tooltipKey,
    required this.message,
    required this.icon,
    required this.color,
    required this.onTap,
  });
  final GlobalKey<TooltipState> tooltipKey;
  final String message;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  @override
  State<_RowAction> createState() => _RowActionState();
}

class _RowActionState extends State<_RowAction> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    final c = enabled ? widget.color : EmsColors.faint;
    return Tooltip(
      key: widget.tooltipKey,
      message: widget.message,
      triggerMode: TooltipTriggerMode.manual,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Pressable(
          onTap: widget.onTap,
          pressedScale: 0.86,
          child: AnimatedContainer(
            duration: EmsMotion.fast,
            curve: EmsMotion.settle,
            width: 34,
            height: 34,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: c.withValues(alpha: _hover && enabled ? 0.14 : 0.07),
              borderRadius: BorderRadius.circular(EmsRadius.xs),
            ),
            child: Icon(widget.icon, size: 18, color: c),
          ),
        ),
      ),
    );
  }
}
