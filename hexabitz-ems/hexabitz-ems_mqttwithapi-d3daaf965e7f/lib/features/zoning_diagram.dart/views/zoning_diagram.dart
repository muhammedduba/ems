import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/models/mdb_model/mdb_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:ems/features/zoning/models/smdb_model/smdb_model.dart';
import 'package:ems/features/zoning_diagram.dart/bloc/zoning_diagram_bloc.dart';
import 'package:ems/features/zoning_diagram.dart/models/zoning_diagram_model.dart';
import 'package:ems/features/zoning_diagram.dart/widgets/diagram_cell.dart';
import 'package:ems/features/zoning_diagram.dart/widgets/diagram_toolBar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graphview/GraphView.dart';

class ZoningDiagramScreen extends StatelessWidget {
  const ZoningDiagramScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.zoning_diagram.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      bottomSheet: const CreditFooter(),
      body: BlocProvider(
        create: (context) => ZoningDiagramBloc()..add(FetchZoningDiagramData()),
        child: Builder(
          builder: (context) => BlocBuilder(
            bloc: BlocProvider.of<ZoningDiagramBloc>(context),
            builder: (context, state) {
              if (state is ZoningDiagramLoading) {
                return const LoadingScreen();
              } else if (state is ZoningDiagramLoaded) {
                if (state.rebuildNUmber == 1) {
                  BlocProvider.of<ZoningDiagramBloc>(context)
                      .add(FetchZoningDiagramData());
                  return const SizedBox();
                }
                return ZoningDiagramView(
                  citiesModel: state.citiesModel,
                  buildingsModel: state.buildingsModel,
                  floorsModel: state.floorsModel,
                  sectionsModel: state.sectionsModel,
                  dbsModel: state.dbsModel,
                  mDBsModel: state.mDBsModel,
                  smDBsModel: state.smDBsModel,
                  apartmentsModel: state.apartmentsModel,
                  metersModel: state.metersModel,
                  commonLocationsModel: state.commonLocationsModel,
                );
              } else if (state is ZoningDiagramLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<ZoningDiagramBloc>(context)
                        .add(FetchZoningDiagramData());
                  },
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}

class ZoningDiagramView extends StatefulWidget {
  final MetersModel? metersModel;
  final CitiesModel? citiesModel;
  final BuildingsModel? buildingsModel;
  final ApartmentsModel? apartmentsModel;
  final CommonLocationsModel? commonLocationsModel;
  final SectionsModel? sectionsModel;
  final FloorsModel? floorsModel;
  final DBsModel? dbsModel;
  final MDBsModel? mDBsModel;
  final SMDBsModel? smDBsModel;
  const ZoningDiagramView(
      {Key? key,
      this.metersModel,
      this.citiesModel,
      this.buildingsModel,
      this.apartmentsModel,
      this.commonLocationsModel,
      this.sectionsModel,
      this.floorsModel,
      this.dbsModel,
      this.mDBsModel,
      this.smDBsModel})
      : super(key: key);

  @override
  State<ZoningDiagramView> createState() => _ZoningDiagramViewState();
}

class _ZoningDiagramViewState extends State<ZoningDiagramView> {
  Graph electricalHierarchyGraph = Graph()..isTree = true;
  Graph physicalHierarchyGraph = Graph()..isTree = true;
  BuchheimWalkerConfiguration mdbBuilder = BuchheimWalkerConfiguration();
  BuchheimWalkerConfiguration buildingBuilder = BuchheimWalkerConfiguration();
  String currentDiagramMode = StringsManager.electrical_hierarchy.tr();
  List<ZoningDiagramNodeModel> root = [];
  List<ZoningDiagramNodeModel> cityNodesList = [];
  List<ZoningDiagramNodeModel> buildingNodesList = [];
  List<ZoningDiagramNodeModel> floorNodesList = [];
  List<ZoningDiagramNodeModel> commonLocationNodesList = [];
  List<ZoningDiagramNodeModel> sectionNodesList = [];
  List<ZoningDiagramNodeModel> apartmentNodesList = [];
  List<ZoningDiagramNodeModel> mdbNodesList = [];
  List<ZoningDiagramNodeModel> smdbNodesList = [];
  List<ZoningDiagramNodeModel> dbNodesList = [];
  List<ZoningDiagramNodeModel> meterNodesList = [];
  List<ZoningDiagramNodeModel> mdbMeterNodesList = [];

  int widthX = 2500;
  int height = 2500;
  void changeDiagramMode(String newMode) {
    currentDiagramMode = newMode;
  }

  void emptyAll() {
    cityNodesList = [];
    buildingNodesList = [];
    floorNodesList = [];
    commonLocationNodesList = [];
    sectionNodesList = [];
    apartmentNodesList = [];
    mdbNodesList = [];
    smdbNodesList = [];
    dbNodesList = [];
    meterNodesList = [];
    mdbMeterNodesList = [];
  }

  void drawDiagram(String value) {
    setState(() {
      currentDiagramMode = value;
    });
  }
  // void drawDiagram() {
  //   setState(() {
  //     for (var i = 0; i < graph.edges.length; i++) {
  //       graph.removeEdge(graph.edges[i]);
  //     }
  //     for (var i = 0; i < graph.nodes.length; i++) {
  //       graph.removeNode(graph.nodes[i]);
  //     }

  //     if (currentDiagramMode == StringsManager.electrical_hierarchy.tr()) {
  //       addMDBDiagramNodes();
  //       addMDBGraphEdges();
  //     } else {
  //       addDiagramNodes();
  //       addGraphEdges();
  //     }
  //   });
  // }

  void addDiagramLevelNodes(
      List<dynamic> dataList,
      List<ZoningDiagramNodeModel> outputList,
      nodeType type,
      String diagramMode) {
    for (var i = 0; i < dataList.length; i++) {
      String parentId = '0';
      if (type == nodeType.building) {
        parentId = nodeType.city.toString() + dataList[i].cityId.toString();
      } else if (type == nodeType.floor) {
        parentId =
            nodeType.building.toString() + dataList[i].buildingId.toString();
      } else if (type == nodeType.section) {
        parentId = nodeType.floor.toString() + dataList[i].floorId.toString();
      } else if (type == nodeType.apartment) {
        parentId =
            nodeType.section.toString() + dataList[i].sectionId.toString();
      } else if (type == nodeType.commonLocation) {
        parentId =
            nodeType.building.toString() + dataList[i].buildingId.toString();
      } else if (type == nodeType.mdb) {
        parentId =
            nodeType.building.toString() + dataList[i].buildingId.toString();
      } else if (type == nodeType.smdb) {
        parentId = nodeType.mdb.toString() + dataList[i].mdbId.toString();
      } else if (type == nodeType.db) {
        parentId = nodeType.smdb.toString() + dataList[i].smdbId.toString();
      } else if (type == nodeType.meter) {
        if (diagramMode == StringsManager.electrical_hierarchy.tr()) {
          parentId = nodeType.db.toString() + dataList[i].dbId.toString();
        } else {
          if (dataList[i].apartmentId == null) {
            parentId = nodeType.commonLocation.toString() +
                dataList[i].commonLocationId.toString();
          } else {
            parentId = nodeType.apartment.toString() +
                dataList[i].apartmentId.toString();
          }
        }
      }
      var temp = ZoningDiagramNodeModel(
          diagramNodeId: type.toString() + dataList[i].id.toString(),
          nodeName: dataList[i].name,
          parentId: parentId,
          type: type);
      outputList.add(temp);
    }
  }

  // void getDimentions() {
  //   if(CityModel.cityDummyData.isNotEmpty)
  //   {
  //      widthX=CityModel.cityDummyData.length;
  //      print('1');
  //          print(widthX);
  //   }
  //    if(BuildingModel.buildingDummyData.length>widthX)
  //       {
  //      widthX=BuildingModel.buildingDummyData.length;
  //       print('2');
  //          print(widthX);
  //   }
  //    if((FloorModel.floorDummyData.length+CommonLocationModel.commonLocationDummyData.length)>widthX)
  //       {
  //      widthX=FloorModel.floorDummyData.length+CommonLocationModel.commonLocationDummyData.length;

  //          print(widthX);
  //   }
  //   widthX*=120;
  //   print(widthX);
  //   // else if(CommonLocationModel.buildingDummyData.length>width)
  //   //         {
  //   //    width=CommonLocationModel.floorDummyData.length;
  //   // }
  //   //else if(BuildingModel.buildingDummyData.length>width)
  // }
  void addDiagramNodes() {
    //getDimentions();
    emptyAll();
    addDiagramLevelNodes(widget.citiesModel?.result ?? [], cityNodesList,
        nodeType.city, StringsManager.physical_hierarchy.tr());
    addDiagramLevelNodes(widget.buildingsModel?.result ?? [], buildingNodesList,
        nodeType.building, StringsManager.physical_hierarchy.tr());
    addDiagramLevelNodes(widget.floorsModel?.result ?? [], floorNodesList,
        nodeType.floor, StringsManager.physical_hierarchy.tr());
    addDiagramLevelNodes(widget.commonLocationsModel?.result ?? [],
        commonLocationNodesList, nodeType.commonLocation, StringsManager.physical_hierarchy.tr());
    addDiagramLevelNodes(widget.sectionsModel?.result ?? [], sectionNodesList,
        nodeType.section, StringsManager.physical_hierarchy.tr());
    addDiagramLevelNodes(widget.apartmentsModel?.result ?? [],
        apartmentNodesList, nodeType.apartment, StringsManager.physical_hierarchy.tr());
    addDiagramLevelNodes(widget.metersModel?.result ?? [], meterNodesList,
        nodeType.meter, StringsManager.physical_hierarchy.tr());
  }

  void addGraphLevelEdges(Graph graph, List<ZoningDiagramNodeModel> parentLevel,
      List<ZoningDiagramNodeModel> childLevel) {
    for (var i = 0; i < parentLevel.length; i++) {
      for (var j = 0; j < childLevel.length; j++) {
        if (childLevel[j].parentId == parentLevel[i].diagramNodeId) {
          graph.addEdge(parentLevel[i].diagramNode, childLevel[j].diagramNode);
        }
      }
    }
  }

  void addGraphEdges() {
    addGraphLevelEdges(physicalHierarchyGraph, root, cityNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, cityNodesList, buildingNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, buildingNodesList, floorNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, buildingNodesList, commonLocationNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, floorNodesList, sectionNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, sectionNodesList, apartmentNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, apartmentNodesList, meterNodesList);
    addGraphLevelEdges(
        physicalHierarchyGraph, commonLocationNodesList, meterNodesList);
  }

  void addMDBDiagramNodes() {
    //getDimentions();
    emptyAll();
    addDiagramLevelNodes(widget.citiesModel?.result ?? [], cityNodesList,
        nodeType.city, StringsManager.electrical_hierarchy.tr());
    addDiagramLevelNodes(widget.buildingsModel?.result ?? [], buildingNodesList,
        nodeType.building, StringsManager.electrical_hierarchy.tr());
    addDiagramLevelNodes(widget.mDBsModel?.result ?? [], mdbNodesList,
        nodeType.mdb, StringsManager.electrical_hierarchy.tr());
    addDiagramLevelNodes(widget.smDBsModel?.result ?? [], smdbNodesList,
        nodeType.smdb, StringsManager.electrical_hierarchy.tr());
    addDiagramLevelNodes(widget.dbsModel?.result ?? [], dbNodesList,
        nodeType.db, StringsManager.electrical_hierarchy.tr());
    addDiagramLevelNodes(widget.metersModel?.result ?? [], mdbMeterNodesList,
        nodeType.meter, StringsManager.electrical_hierarchy.tr());
  }

  void addMDBGraphEdges() {
    addGraphLevelEdges(electricalHierarchyGraph, root, cityNodesList);
    addGraphLevelEdges(
        electricalHierarchyGraph, cityNodesList, buildingNodesList);
    addGraphLevelEdges(
        electricalHierarchyGraph, buildingNodesList, mdbNodesList);
    addGraphLevelEdges(electricalHierarchyGraph, mdbNodesList, smdbNodesList);
    addGraphLevelEdges(electricalHierarchyGraph, smdbNodesList, dbNodesList);
    addGraphLevelEdges(
        electricalHierarchyGraph, dbNodesList, mdbMeterNodesList);
  }

  GraphView getGraph(Graph graph, dynamic builder) {
    return GraphView(
      graph: graph,
      algorithm: BuchheimWalkerAlgorithm(
        builder,
        TreeEdgeRenderer(builder),
      ),
      paint: Paint()
        ..color = Colors.green
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke,
      builder: (Node node) {
        var a = node.key!.value as ZoningDiagramNodeIdModel;

        return DiagramCell(
          cellName: a.name,
          cellType: a.type,
        );
      },
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    root.add(ZoningDiagramNodeModel(
        diagramNodeId: '0',
        nodeName: '_',
        type: nodeType.non,
        parentId: '_'));
    electricalHierarchyGraph.addNode(root[0].diagramNode);
    physicalHierarchyGraph.addNode(root[0].diagramNode);
    addMDBDiagramNodes();
    addMDBGraphEdges();
    addDiagramNodes();
    addGraphEdges();

    buildingBuilder
      ..siblingSeparation = (20)
      ..levelSeparation = (20)
      ..subtreeSeparation = (20)
      ..orientation = (BuchheimWalkerConfiguration.ORIENTATION_TOP_BOTTOM);
    mdbBuilder
      ..siblingSeparation = (20)
      ..levelSeparation = (20)
      ..subtreeSeparation = (20)
      ..orientation = (BuchheimWalkerConfiguration.ORIENTATION_TOP_BOTTOM);
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Padding(
      padding:
          EdgeInsets.only(bottom: 30.h, top: 10.h, left: 10.w, right: 10.w),
      child: SizedBox(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4), topRight: Radius.circular(4)),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 3.0.h),
            child: SizedBox(
              child: DecoratedBox(
                decoration: const BoxDecoration(color: Colors.white),
                child: Flex(
                  direction: Axis.vertical,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      flex: Responsive.isMobile(context) ? 5 : 2,
                      fit: FlexFit.tight,
                      child: Padding(
                        padding:
                            EdgeInsets.only(left: 5.w, right: 5.w, top: 10.h),
                        child: Flex(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          direction: Responsive.isMobile(context)
                              ? Axis.vertical
                              : Axis.horizontal,
                          children: [
                            Text(
                              StringsManager.zoning_diagram.tr(),
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w700,
                                  fontSize:
                                      Responsive.isMobile(context) ? 24 : 20.0),
                            ),
                            DiagramToolbar(
                              drawDiagram: drawDiagram,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      fit: FlexFit.tight,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.0.w, vertical: 5.0),
                        child: const Divider(color: Colors.black26),
                      ),
                    ),
                    Flexible(
                      flex: 20,
                      fit: FlexFit.tight,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: const BorderRadius.all(
                                Radius.circular(5),
                              ),
                              border: Border.all(
                                color: Colors.black26,
                              ),
                            ),
                            child: InteractiveViewer(
                              constrained: false,
                              boundaryMargin: const EdgeInsets.only(
                                left: 500,
                                right: 500,
                                top: 500,
                                bottom: 500,
                              ),
                              child: currentDiagramMode ==
                                      StringsManager.electrical_hierarchy.tr()
                                  ? getGraph(
                                      electricalHierarchyGraph, mdbBuilder)
                                  : getGraph(
                                      physicalHierarchyGraph, buildingBuilder),
                            ),
                          ),
                        ),
                      ),
                    ),
/*                    Flexible(
                      flex: 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(right: 5.0.w),
                            child: const ElevatedButton(
                              child: Text('Save'),
                              onPressed: null,
                            ),
                          ),
                        ],
                      ),
                    ),*/
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
