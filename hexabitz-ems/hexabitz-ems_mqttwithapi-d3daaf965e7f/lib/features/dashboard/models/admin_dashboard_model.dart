class AdminDashboard {
  int? gasMetersCount;
  int? waterMeterCount;
  int? electricityMeterCount;
  int? alertMessagesCount;
  double? electricityConsumptionSum;
  double? waterConsumptionSum;
  double? gasConsumptionSum;
  double? electricityDailyBenchmark;
  double? waterDailyBenchmark;
  double? gasDailyBenchmark;
  int? buildingsCount;
  int? apartmentsCount;

  AdminDashboard(
      {this.gasMetersCount,
      this.waterMeterCount,
      this.electricityMeterCount,
      this.alertMessagesCount,
      this.electricityConsumptionSum,
      this.waterConsumptionSum,
      this.gasConsumptionSum,
      this.electricityDailyBenchmark,
      this.waterDailyBenchmark,
      this.gasDailyBenchmark,
      this.buildingsCount,
      this.apartmentsCount});

  AdminDashboard.fromJson(Map<String, dynamic> json) {
    gasMetersCount = json['gasMetersCount'];
    waterMeterCount = json['waterMeterCount'];
    electricityMeterCount = json['electricityMeterCount'];
    alertMessagesCount = json['alertMessagesCount'];
    electricityConsumptionSum = json['electricityConsumptionSum'] / 1;
    waterConsumptionSum = json['waterConsumptionSum'] / 1;
    gasConsumptionSum = json['gasConsumptionSum'] / 1;
    electricityDailyBenchmark = json['electricityDailyBenchmark'] / 1;
    waterDailyBenchmark = json['waterDailyBenchmark'] / 1;
    gasDailyBenchmark = json['gasDailyBenchmark'] / 1;
    buildingsCount = json['buildingsCount'];
    apartmentsCount = json['apartmentsCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gasMetersCount'] = gasMetersCount;
    data['waterMeterCount'] = waterMeterCount;
    data['electricityMeterCount'] = electricityMeterCount;
    data['alertMessagesCount'] = alertMessagesCount;
    data['electricityConsumptionSum'] = electricityConsumptionSum;
    data['waterConsumptionSum'] = waterConsumptionSum;
    data['gasConsumptionSum'] = gasConsumptionSum;
    data['electricityDailyBenchmark'] = electricityDailyBenchmark;
    data['waterDailyBenchmark'] = waterDailyBenchmark;
    data['gasDailyBenchmark'] = gasDailyBenchmark;
    data['buildingsCount'] = buildingsCount;
    data['apartmentsCount'] = apartmentsCount;
    return data;
  }
}
