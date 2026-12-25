import '../../../core/utilities/classes.dart';

class ReportChartModel {
  String? name;
  int? type;
  String? date;
  List<int>? meterIds;
  List<int>? tagIds;
  List<Graph>? graph;
  int? parameterId;
  double? benchmark;
  List<String>? barTitles;

  ReportChartModel({this.name,this.type,this.date,this.meterIds,this.tagIds,this.graph,this.parameterId,this.benchmark,this.barTitles});
}


