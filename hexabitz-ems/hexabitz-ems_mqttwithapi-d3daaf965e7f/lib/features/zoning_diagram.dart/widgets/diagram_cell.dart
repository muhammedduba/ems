import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/features/zoning_diagram.dart/models/zoning_diagram_model.dart';
import 'package:material_ui/material_ui.dart';

/// One node of the zoning tree: a small card with a tinted icon per type.
class DiagramCell extends StatefulWidget {
  const DiagramCell({
    super.key,
    required this.cellName,
    required this.cellType,
  });
  final String cellName;
  final nodeType cellType;

  @override
  State<DiagramCell> createState() => _DiagramCellState();
}

class _DiagramCellState extends State<DiagramCell> {
  bool _hover = false;

  (IconData, Color) get _look => switch (widget.cellType) {
        nodeType.city => (Icons.location_city_rounded, EmsColors.indigo),
        nodeType.building => (Icons.apartment_rounded, EmsColors.buildings),
        nodeType.apartment => (Icons.door_front_door_outlined, EmsColors.brandDeep),
        nodeType.commonLocation => (Icons.groups_2_outlined, EmsColors.brandDeep),
        nodeType.section => (Icons.dashboard_outlined, EmsColors.indigo),
        nodeType.floor => (Icons.layers_outlined, EmsColors.indigo),
        nodeType.db ||
        nodeType.mdb ||
        nodeType.smdb =>
          (Icons.electrical_services_rounded, EmsColors.electricity),
        nodeType.meter => (Icons.speed_rounded, EmsColors.water),
        nodeType.non => (Icons.hub_outlined, EmsColors.muted),
      };

  @override
  Widget build(BuildContext context) {
    final (icon, tone) = _look;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: _hover ? 1.05 : 1,
        duration: EmsMotion.base,
        curve: EmsMotion.settle,
        child: AnimatedContainer(
          duration: EmsMotion.base,
          curve: EmsMotion.settle,
          height: 56,
          width: 132,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: EmsColors.surface,
            borderRadius: BorderRadius.circular(EmsRadius.md),
            border: Border.all(
                color: _hover ? tone.withValues(alpha: .6) : EmsColors.line),
            boxShadow: _hover ? EmsShadows.lifted : EmsShadows.card,
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 17, color: tone),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.cellName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'CAIRO',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: EmsColors.ink,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
