import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:material_ui/material_ui.dart';

class SimpleButton extends StatefulWidget {
  final Color? backgroundColor;
  final VoidCallback? onPressed;
  final String title;
  final bool? isRounded;
  final Color? textColor;
  final Color? borderColor;
  final Widget? child;
  final bool justBorder;
  final bool noButton;
  final double? height;

  const SimpleButton(
      {Key? key,
      this.backgroundColor,
      this.noButton = false,
      this.textColor,
      this.height,
      this.justBorder = false,
      this.borderColor,
      this.child,
      this.isRounded = false,
      required this.onPressed,
      required this.title})
      : super(key: key);

  @override
  _SimpleButtonState createState() => _SimpleButtonState();
}

class _SimpleButtonState extends State<SimpleButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null || widget.noButton;
    final bg = widget.justBorder
        ? Colors.transparent
        : (enabled
            ? (widget.backgroundColor ?? EmsColors.brandDeep)
            : EmsColors.lineStrong);
    final fg = widget.textColor ??
        (widget.justBorder ? EmsColors.ink : Colors.white);
    return MouseRegion(
      cursor: widget.onPressed != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Pressable(
        onTap: widget.onPressed,
        pressedScale: 0.97,
        child: AnimatedContainer(
          duration: EmsMotion.base,
          curve: EmsMotion.settle,
          height: widget.height ?? 48,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: bg,
            gradient: (!widget.justBorder &&
                    enabled &&
                    widget.backgroundColor == null)
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _hover
                        ? const [EmsColors.brand, EmsColors.brandDeep]
                        : const [EmsColors.brandDeep, Color(0xFF066F94)],
                  )
                : null,
            borderRadius:
                BorderRadius.circular(widget.isRounded! ? 16 : EmsRadius.md),
            border: Border.all(
                color: widget.justBorder
                    ? (widget.borderColor ?? EmsColors.line)
                    : Colors.transparent),
            boxShadow: (!widget.justBorder && enabled)
                ? [
                    BoxShadow(
                      color: EmsColors.brandDeep
                          .withValues(alpha: _hover ? 0.32 : 0.2),
                      blurRadius: _hover ? 22 : 14,
                      offset: const Offset(0, 8),
                    )
                  ]
                : const [],
          ),
          child: widget.child ??
              Text(
                widget.title,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .copyWith(color: fg, fontSize: 15),
              ),
        ),
      ),
    );
  }
}
