import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_core/theme.dart';

import 'ems_motion.dart';
import 'ems_tokens.dart';

/// White rounded surface with an optional title row.
class EmsPanel extends StatelessWidget {
  const EmsPanel({
    super.key,
    this.title,
    this.subtitle,
    this.trailing,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.expandChild = false,
    this.icon,
    this.color,
  });

  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool expandChild;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final header = title == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                if (icon != null) ...[
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: (color ?? EmsColors.brand).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(EmsRadius.sm),
                    ),
                    child: Icon(
                      icon,
                      size: 18,
                      color: color ?? EmsColors.brandDeep,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title!, style: theme.textTheme.headlineMedium),
                      if (subtitle != null)
                        Text(subtitle!, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? EmsColors.surface,
        borderRadius: EmsRadius.card,
        border: Border.all(color: EmsColors.line),
        boxShadow: EmsShadows.card,
      ),
      // A see-through Material so tiles and ink inside paint on the card.
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: expandChild ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (header != null) header,
              if (expandChild) Expanded(child: child) else child,
            ],
          ),
        ),
      ),
    );
  }
}

/// Frame for every table page: the panel title, the toolbar and the grid.
class EmsGridPanel extends StatelessWidget {
  const EmsGridPanel({
    super.key,
    required this.title,
    required this.toolbar,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget toolbar;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final compact = EmsBreakpoints.compactWidth(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(compact ? 10 : 24, 8, compact ? 10 : 24, 16),
      child: EmsEntrance(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: EmsColors.surface,
            borderRadius: EmsRadius.card,
            border: Border.all(color: EmsColors.line),
            boxShadow: EmsShadows.card,
          ),
          child: ClipRRect(
            borderRadius: EmsRadius.card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 16, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      if (trailing != null)
                        EmsEntrance(index: 3, child: trailing!),
                    ],
                  ),
                ),
                EmsEntrance(
                  index: 2,
                  offset: const Offset(0, 8),
                  child: toolbar,
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: EmsEntrance(
                    index: 4,
                    offset: const Offset(0, 16),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bar under a grid that holds the pager.
class EmsGridFooter extends StatelessWidget {
  const EmsGridFooter({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: EmsColors.surfaceSunk,
        border: Border(top: BorderSide(color: EmsColors.line)),
      ),
      child: child,
    );
  }
}

/// Shared look of every Syncfusion data grid.
class EmsGridTheme extends StatelessWidget {
  const EmsGridTheme({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SfDataGridTheme(
        data: SfDataGridThemeData(
          headerColor: EmsColors.surfaceSunk,
          headerHoverColor: EmsColors.surfaceHover,
          gridLineColor: EmsColors.line,
          gridLineStrokeWidth: 1,
          selectionColor: EmsColors.brandSoft,
          rowHoverColor: EmsColors.surfaceHover,
          rowHoverTextStyle: text.bodyMedium?.copyWith(color: EmsColors.ink),
          sortIconColor: EmsColors.brandDeep,
          frozenPaneLineColor: EmsColors.lineStrong,
          currentCellStyle: const DataGridCurrentCellStyle(
            borderColor: EmsColors.brand,
            borderWidth: 1.2,
          ),
        ),
        child: child,
      ),
    );
  }
}

/// Small rounded label used inside cells (for example yes/no states).
class EmsPill extends StatelessWidget {
  const EmsPill({super.key, required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color),
      ),
    );
  }
}
