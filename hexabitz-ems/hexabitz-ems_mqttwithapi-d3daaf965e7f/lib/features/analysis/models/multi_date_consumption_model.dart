class MultiDateConsumptionModel {
  List<int>? meterIds = [];
  String? date1;
  String? date2;
  int? tagId;
  int? dateGroup;
  Graph? graph;
  double? benchmark;

  MultiDateConsumptionModel(
      {this.meterIds,
      this.date1,
      this.date2,
      this.tagId,
      this.dateGroup,
      this.graph,
      this.benchmark = 0});

  MultiDateConsumptionModel.fromJson(Map<String, dynamic> json) {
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
    data['meterIds'] = meterIds;
    data['date1'] = date1;
    data['date2'] = date2;
    data['tagId'] = tagId;
    data['dateGroup'] = dateGroup;
    data['graph'] = graph;
    data['benchmark'] = benchmark;
    return data;
  }
}

class Graph {
  String? graphName;
  String? unit;
  List<GraphBar>? details = [];

  Graph({this.graphName, this.details, this.unit});

  Graph.fromJson(Map<String, dynamic> json) {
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
