import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'ems_motion.dart';
import 'ems_tokens.dart';

/// Opens [builder] over a soft blurred backdrop; the card grows from 94%
/// with a light overshoot and fades in.
Future<T?> showEmsDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierDismissible: barrierDismissible,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 460),
    pageBuilder: (context, a1, a2) => builder(context),
    transitionBuilder: (context, anim, _, child) {
      final reduced = EmsMotion.reduced(context);
      final t = reduced
          ? anim.value
          : (anim.status == AnimationStatus.reverse
              ? Curves.easeIn.transform(anim.value)
              : EmsMotion.settle.transform(anim.value));
      final fade = Curves.easeOut.transform(anim.value);
      return Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8 * fade, sigmaY: 8 * fade),
                child: ColoredBox(
                    color: EmsColors.ink.withValues(alpha: 0.28 * fade)),
              ),
            ),
          ),
          Opacity(
            opacity: fade,
            child: Transform.translate(
              offset: Offset(0, 22 * (1 - t)),
              child: Transform.scale(scale: 0.94 + 0.06 * t, child: child),
            ),
          ),
        ],
      );
    },
  );
}

class EmsDialog {
  EmsDialog._();

  /// Asks a yes/no question; returns true only when the user confirms.
  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required String cancelLabel,
    bool danger = true,
  }) async {
    final r = await showEmsDialog<bool>(
      context: context,
      builder: (ctx) => _ConfirmCard(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        danger: danger,
      ),
    );
    return r ?? false;
  }
}

class _ConfirmCard extends StatelessWidget {
  const _ConfirmCard({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.danger,
  });

  final String title, message, confirmLabel, cancelLabel;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final tone = danger ? EmsColors.danger : EmsColors.warning;
    final theme = Theme.of(context);
    return EmsDialogCard(
      width: 420,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EmsEntrance(
              delay: const Duration(milliseconds: 120),
              scale: 0.6,
              offset: Offset.zero,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                    danger
                        ? Icons.delete_outline_rounded
                        : Icons.warning_amber_rounded,
                    color: tone),
              ),
            ),
            const SizedBox(height: 16),
            Text(title, style: theme.textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(message,
                style: theme.textTheme.bodyLarge
                    ?.copyWith(color: EmsColors.inkSoft)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(cancelLabel),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: tone),
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(confirmLabel),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The white rounded card used by every dialog and form sheet.
class EmsDialogCard extends StatelessWidget {
  const EmsDialogCard({
    super.key,
    required this.child,
    this.width = 520,
    this.maxHeightFactor = 0.9,
  });

  final Widget child;
  final double width;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: width,
            maxHeight: size.height * maxHeightFactor,
          ),
          // The shadow sits behind the card, never over its content.
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(EmsRadius.xl),
              boxShadow: EmsShadows.dialog,
            ),
            child: Material(
              color: EmsColors.surface,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(EmsRadius.xl)),
              clipBehavior: Clip.antiAlias,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Form dialog with a title bar and a close button; used for every
/// "new" and "edit" row.
Future<T?> showEmsFormDialog<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  double width = 560,
  IconData icon = Icons.edit_note_rounded,
}) {
  return showEmsDialog<T>(
    context: context,
    builder: (ctx) => EmsDialogCard(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EmsSheetHeader(title: title, icon: icon),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: EmsEntrance(
                delay: const Duration(milliseconds: 90),
                offset: const Offset(0, 10),
                child: Builder(builder: builder),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class EmsSheetHeader extends StatelessWidget {
  const EmsSheetHeader({super.key, required this.title, this.icon});
  final String title;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 10, 8),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: EmsColors.brandSoft,
                borderRadius: BorderRadius.circular(EmsRadius.sm),
              ),
              child: Icon(icon, size: 20, color: EmsColors.brandDeep),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Text(title,
                style: Theme.of(context).textTheme.headlineMedium,
                overflow: TextOverflow.ellipsis),
          ),
          IconButton(
            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
  }
}
