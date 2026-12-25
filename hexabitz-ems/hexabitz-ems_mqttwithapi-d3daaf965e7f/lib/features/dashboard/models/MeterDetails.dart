import 'package:cupertino_ui/cupertino_ui.dart';

class MeterDetails {
  final double? water, Electricity, Gas, maxWater, maxElectricity, maxGas;
  final Color? watercolor, Electricitycolor, Gascolor;
  MeterDetails(
      {this.water,
      this.maxWater,
      this.Electricity,
      this.maxElectricity,
      this.Gas,
      this.maxGas,
      this.watercolor,
      this.Electricitycolor,
      this.Gascolor});
}

MeterDetails meterDetails = MeterDetails(
  water: 250,
  maxWater: 200,
  watercolor: const Color(0xFF26E5FF),
  Electricity: 153,
  maxElectricity: 200,
  Electricitycolor: const Color(0xFFFFCF26),
  Gas: 187,
  maxGas: 200,
  Gascolor: const Color(0xFFEE2727),
);
