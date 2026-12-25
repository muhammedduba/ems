import 'package:auto_size_text/auto_size_text.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Square outlined tool button with an optional label.
class TableButton extends StatefulWidget {
  final Function onPressedFunction;
  final String label;
  final Widget child;
  final Color? color;
  const TableButton(
      {Key? key,
      required this.onPressedFunction,
      required this.child,
      this.label = '',
      this.color})
      : super(key: key);

  @override
  State<TableButton> createState() => _TableButtonState();
}

class _TableButtonState extends State<TableButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Pressable(
        pressedScale: 0.92,
        onTap: () => widget.onPressedFunction(),
        child: AnimatedContainer(
          duration: EmsMotion.fast,
          curve: EmsMotion.settle,
          height: 40,
          constraints: const BoxConstraints(minWidth: 40),
          padding: EdgeInsets.symmetric(horizontal: widget.label.isEmpty ? 0 : 12),
          decoration: BoxDecoration(
            color: widget.color ?? (_hover ? EmsColors.surfaceHover : EmsColors.surface),
            borderRadius: BorderRadius.circular(EmsRadius.sm),
            border: Border.all(color: _hover ? EmsColors.lineStrong : EmsColors.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              widget.child,
              if (widget.label.isNotEmpty) ...[
                const SizedBox(width: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 160),
                  child: AutoSizeText(
                    widget.label,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.labelLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
