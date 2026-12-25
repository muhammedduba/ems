class ParameterReportModel {
  List<int>? meterIds = [];
  List<int>? tagIds = [];
  int? parameterId;
  String? date1;
  String? date2;
  int? dateGrouping;
  ChartData? graph;

  ParameterReportModel({
    this.meterIds,
    this.tagIds,
    this.parameterId,
    this.date1,
    this.date2,
    this.dateGrouping,
    this.graph,
  });

  ParameterReportModel.fromJson(Map<String, dynamic> json) {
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
    parameterId = json['parameterId'];
    date1 = json['date1'];
    date2 = json['date2'];
    dateGrouping = json['dateGrouping'];
    graph = ChartData.fromJson(json['chartData']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['meterIds'] = meterIds;
    data['tagIds'] = tagIds;
    data['parameterId'] = parameterId;
    data['date1'] = date1;
    data['date2'] = date2;
    data['dateGrouping'] = dateGrouping;
    data['chartData'] = graph;
    return data;
  }
}

class ChartData {
  String? graphName;
  String? unit;
  List<GraphBar>? details = [];

  ChartData({this.graphName, this.details, this.unit});

  ChartData.fromJson(Map<String, dynamic> json) {
    graphName = json['graphName'];
    unit = json['unit'];
    if (json['details'] != null) {
      json['details'].forEach((v) {
        details!.add(GraphBar.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['graphName'] = graphName;
    data['unit'] = unit;
    if (details != null) {
      data['details'] = details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GraphBar {
  String? date;
  double? value;

  GraphBar({this.date, this.value});

  GraphBar.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    value = json['value'] / 1;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['date'] = date;
    data['value'] = value;
    return data;
  }
}
