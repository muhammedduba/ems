
import 'package:ems/features/zoning_diagram.dart/models/zoning_diagram_model.dart';
import 'package:material_ui/material_ui.dart';

class DiagramCell extends StatelessWidget {
  const DiagramCell({
    required this.cellName,
    required this.cellType,
  });
  final String cellName;
  final nodeType cellType;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: 120,
      child: DecoratedBox(
        decoration: const BoxDecoration(),
        child: InkWell(
          onTap: () {
            // addNewCell(context);
          },
          child: Card(
            child: Center(
              child: Text(cellName),
            ),
          ),
        ),
      ),
    );
  }
}
