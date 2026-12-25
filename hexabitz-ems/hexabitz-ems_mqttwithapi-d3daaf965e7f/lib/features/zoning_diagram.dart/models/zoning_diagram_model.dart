import 'package:graphview/GraphView.dart';

enum nodeType {
  non,
  city,
  building,
  apartment,
  commonLocation,
  section,
  floor,
  db,
  mdb,
  smdb,
  meter
}

class ZoningDiagramNodeModel {
  ZoningDiagramNodeModel({
    required this.diagramNodeId,
    required this.nodeName,
    this.parentId = '0',
    required this.type,
  }) {
    diagramNode = Node.Id(ZoningDiagramNodeIdModel(
        id: diagramNodeId, name: nodeName, type: type));
  }
  final String diagramNodeId;
  late final Node diagramNode;
  final String nodeName;
  final String parentId;
  final nodeType type;
}

class ZoningDiagramNodeIdModel {
  ZoningDiagramNodeIdModel({
    required this.id,
    required this.name,
    required this.type,
  });
  final String id;
  final String name;
  final nodeType type;
}
