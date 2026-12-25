import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/features/zoning_diagram.dart/models/zoning_diagram_model.dart';
import 'package:ems/features/zoning_diagram.dart/widgets/diagram_cell.dart';
import 'package:material_ui/material_ui.dart';
import 'package:graphview/GraphView.dart';

class GraphWidget extends StatefulWidget {
  const GraphWidget(this.graph,this.builder);
  final  Graph graph;
  final BuchheimWalkerConfiguration builder;

  @override
  State<GraphWidget> createState() => _GraphWidgetState();
}

class _GraphWidgetState extends State<GraphWidget> {
  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      boundaryMargin:
          const EdgeInsets.only(left: 500, right: 500, top: 500, bottom: 500),
      child: Center(
          child: GraphView(
        graph: widget.graph,
        algorithm: BuchheimWalkerAlgorithm(
          widget.builder,
          TreeEdgeRenderer(widget.builder),
        ),
        paint: Paint()
          ..color = EmsColors.lineStrong
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke,
        builder: (Node node) {
          var a = node.key!.value as ZoningDiagramNodeIdModel;

          return DiagramCell(
            cellName: a.name,
            cellType: a.type,
          );
        },
      )),
    );
  }
}
