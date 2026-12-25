import 'package:material_ui/material_ui.dart';

import 'ems_tokens.dart';

/// "Label : field" line used by every new/edit form.
class EmsFieldRow extends StatelessWidget {
  const EmsFieldRow({super.key, required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 560;
    final text = Text(
      label,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(color: EmsColors.inkSoft),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [text, const SizedBox(height: 6), child],
            )
          : Row(
              children: [
                SizedBox(width: 150, child: text),
                const SizedBox(width: 12),
                Expanded(child: child),
              ],
            ),
    );
  }
}

/// Wrapper kept for the old form cards: no frame of its own, the dialog
/// already gives the surface.
class EmsFormCard extends StatelessWidget {
  const EmsFormCard({super.key, required this.child, this.margin, this.color, this.elevation, this.shape});
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? elevation;
  final ShapeBorder? shape;
  @override
  Widget build(BuildContext context) => child;
}
