class UserDashboard {
  int? electricityConsumptionSum;
  int? waterConsumptionSum;
  int? gasConsumptionSum;
  int? electricityDailyBenchmark;
  int? waterDailyBenchmark;
  int? gasDailyBenchmark;
  List<Graph>? dailyElectricityConsumption = [];
  List<Graph>? dailyWaterConsumption = [];
  List<Graph>? dailyGasConsumption = [];

  UserDashboard(
      {this.electricityConsumptionSum,
      this.waterConsumptionSum,
      this.gasConsumptionSum,
      this.electricityDailyBenchmark,
      this.waterDailyBenchmark,
      this.gasDailyBenchmark,
      this.dailyElectricityConsumption,
      this.dailyGasConsumption,
      this.dailyWaterConsumption});

  UserDashboard.fromJson(Map<String, dynamic> json) {
    electricityConsumptionSum = json['electricityConsumptionSum'];
    waterConsumptionSum = json['waterConsumptionSum'];
    gasConsumptionSum = json['gasConsumptionSum'];
    electricityDailyBenchmark = json['electricityDailyBenchmark'];
    waterDailyBenchmark = json['waterDailyBenchmark'];
    gasDailyBenchmark = json['gasDailyBenchmark'];
    if (json['dailyElectricityConsumption'] != null) {
      json['dailyElectricityConsumption'].forEach((v) {
        dailyElectricityConsumption!.add(Graph.fromJson(v));
      });
    }
    if (json['dailyWaterConsumption'] != null) {
      json['dailyWaterConsumption'].forEach((v) {
        dailyWaterConsumption!.add(Graph.fromJson(v));
      });
    }
    if (json['dailyGasConsumption'] != null) {
      json['dailyGasConsumption'].forEach((v) {
        dailyGasConsumption!.add(Graph.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['electricityConsumptionSum'] = electricityConsumptionSum;
    data['waterConsumptionSum'] = waterConsumptionSum;
    data['gasConsumptionSum'] = gasConsumptionSum;
    data['electricityDailyBenchmark'] = electricityDailyBenchmark;
    data['waterDailyBenchmark'] = waterDailyBenchmark;
    data['gasDailyBenchmark'] = gasDailyBenchmark;
    if (dailyElectricityConsumption != null) {
      data['dailyElectricityConsumption'] =
          dailyElectricityConsumption!.map((v) => v.toJson()).toList();
    }
    if (dailyWaterConsumption != null) {
      data['dailyWaterConsumption'] =
          dailyWaterConsumption!.map((v) => v.toJson()).toList();
    }
    if (dailyGasConsumption != null) {
      data['dailyGasConsumption'] =
          dailyGasConsumption!.map((v) => v.toJson()).toList();
    }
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
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['date'] = date;
    data['value'] = value;
    return data;
  }
}
