import 'package:material_ui/material_ui.dart';

import 'ems_tokens.dart';

/// Button styles in the EMS palette, used where a page tinted a button.
class EmsButtons {
  EmsButtons._();

  /// A solid button in [color] that keeps the theme's shape and padding.
  static ButtonStyle solid(Color color) => ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.disabled)
                ? EmsColors.line
                : (s.contains(WidgetState.hovered)
                    ? Color.lerp(color, Colors.black, .08)
                    : color)),
        foregroundColor: WidgetStatePropertyAll(
            color == EmsColors.lineStrong ? EmsColors.inkSoft : Colors.white),
        overlayColor:
            WidgetStatePropertyAll(Colors.white.withValues(alpha: 0.12)),
        shadowColor: WidgetStatePropertyAll(color.withValues(alpha: .35)),
        animationDuration: const Duration(milliseconds: 240),
      );

  /// A soft, tinted button for secondary actions such as Reset.
  static ButtonStyle soft(Color color) => ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.hovered)
                ? color.withValues(alpha: .18)
                : color.withValues(alpha: .10)),
        foregroundColor: WidgetStatePropertyAll(color),
        overlayColor: WidgetStatePropertyAll(color.withValues(alpha: .08)),
      );
}
