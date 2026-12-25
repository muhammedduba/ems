import '../../../core/utilities/classes.dart';

class MultipleMeterReport {
  List<MultiDateModel>? result = [];

  MultipleMeterReport({this.result});

  MultipleMeterReport.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      json['result'].forEach((v) {
        result!.add(MultiDateModel.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MultiDateModel {
  List<int>? meterIds = [];
  String? date1;
  String? date2;
  int? tagId;
  int? dateGroup;
  Graph? graph;
  double? benchmark;

  MultiDateModel(
      {this.meterIds,
      this.date1,
      this.date2,
      this.tagId,
      this.dateGroup,
      this.graph,
      this.benchmark});

  MultiDateModel.fromJson(Map<String, dynamic> json) {
    if (json['meterIds'] != null) {
      json['meterIds'].forEach((v) {
        meterIds!.add(v);
      });
    }
    date1 = json['date1'];
    date2 = json['date2'];
    tagId = json['tagId'];
    dateGroup = json['dateGroup'];
    graph = Graph.fromJson(json['graph']);
    benchmark = json['benchmark'] / 1;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['meterId'] = meterIds;
    data['date1'] = date1;
    data['date2'] = date2;
    data['tagId'] = tagId;
    data['dateGroup'] = dateGroup;
    data['graph'] = graph;
    data['benchmark'] = benchmark;
    return data;
  }
}


class MultiDateRequestModel {
  List<int>? meterIds;
  List<int>? tagIds = [];
  int? parameterId;
  String? date1;
  String? date2;
  int? dateGrouping;
  Graph? chartData;

  MultiDateRequestModel(
      {this.meterIds,
      this.tagIds,
      this.date1,
      this.date2,
      this.dateGrouping,
      this.chartData,
      this.parameterId = 0});

  MultiDateRequestModel.fromJson(Map<String, dynamic> json) {
    if (json['meterIds'] != null) {
      json['meterIds'].forEach((v) {
        meterIds!.add(v);
      });
    }
    if (json['tagIds'] != null) {
      json['tagIds'].forEach((v) {
        tagIds!.add(v);
      });
    }
    date1 = json['date1'];
    date2 = json['date2'];
    parameterId = json['parameterId'];
    dateGrouping = json['dateGrouping'];
    chartData = Graph.fromJson(json['chartData']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['meterIds'] = meterIds;
    data['tagIds'] = tagIds;
    data['date1'] = date1;
    data['date2'] = date2;
    data['parameterId'] = parameterId;
    data['dateGrouping'] = dateGrouping;
    data['chartData'] = chartData;
    return data;
  }
}
