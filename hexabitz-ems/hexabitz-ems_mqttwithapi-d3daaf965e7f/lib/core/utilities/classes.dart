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
