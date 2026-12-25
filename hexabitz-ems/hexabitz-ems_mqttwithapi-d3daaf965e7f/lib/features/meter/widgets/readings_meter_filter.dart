import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/reading_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ReadingsMeterFilter extends StatefulWidget {
  const ReadingsMeterFilter({
    required this.allMeters,
    required this.allReadings,
    required this.filterAndUpdate,
    required this.refresh,
  });
  final Function filterAndUpdate;
  final Function refresh;
  final MetersModel allMeters;
  final ReadingsModel allReadings;
  @override
  State<ReadingsMeterFilter> createState() => _ReadingsMeterFilterState();
}

class _ReadingsMeterFilterState extends State<ReadingsMeterFilter> {
  String meterName = '';
  Map<int, String> tags = <int, String>{};
  Map<int, String> meters = <int, String>{};
  bool enableEndDateTime = false;
  bool enableDateGroup = false;
  DateTime startDateTime = DateTime.now();
  DateTime endDateTime = DateTime.now();
  StreamController<int> stream = StreamController.broadcast();

  void onchangeMeterNameDropdown(String val) {
    meterName = val;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //tagName = tags.values.elementAt(0);

    meters = Map.fromIterables(
        widget.allMeters.result!.map((e) => e.id).toList(),
        widget.allMeters.result!.map((e) => e.name).toList());
    //apartmentName = apartments.values.elementAt(0);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: SizedBox(
        height: Responsive.isMobile(context) ? 200 : 75,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: const BorderRadius.all(Radius.circular(5))),
          child: Flex(
            direction:
                Responsive.isMobile(context) ? Axis.vertical : Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 4,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 10.0.h),
                  child: SimpleDropDown(
                    stream: stream,
                    onSelected: onchangeMeterNameDropdown,
                    enable: true,
                    defaultText: StringsManager.select_meter_with_three_dots.tr(),
                    label: StringsManager.meter.tr(),
                    items: meters.values.toList(),
                  ),
                ),
              ),
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10.0, vertical: 10.0),
                  child: Flex(
                    direction: Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        flex: 1,
                        fit: FlexFit.tight,
                        child: SizedBox(
                          height: double.infinity,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateColor.resolveWith(
                                    (states) => Colors.blue[400]!)),
                            onPressed: () {
                              if ((meterName.isNotEmpty)) {
                                var meterId = meters.keys.firstWhere(
                                    (element) => meters[element] == meterName);
                                List<ReadingModel> newSource = [];
                                for (var i = 0;
                                    i < widget.allReadings.result!.length;
                                    i++) {
                                  if (widget.allReadings.result![i].meter ==
                                      meterName) {
                                    newSource
                                        .add(widget.allReadings.result![i]);
                                  }
                                }
                                widget.filterAndUpdate(newSource);
                              } else {
                                ScaffoldMessenger.of(context)
                                    .removeCurrentSnackBar();
                                ScaffoldMessenger.of(context)
                                    .showSnackBar( SnackBar(
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5))),
                                  duration: Duration(milliseconds: 2000),
                                  content: Text(
                                      StringsManager.please_enter_all_required_information.tr()),
                                ));
                              }
                            },
                            child: AutoSizeText(
                              StringsManager.filter.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        // height: 10.h,
                        width: 5.w,
                      ),
                      Flexible(
                        flex: 1,
                        fit: FlexFit.tight,
                        child: SizedBox(
                          height: double.infinity,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateColor.resolveWith(
                                    (states) => Colors.green[400]!)),
                            onPressed: () {
                              widget.refresh();
                            },
                            child: AutoSizeText(
                              StringsManager.refresh.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        // height: 10.h,
                        width: 5.w,
                      ),
                      Flexible(
                        flex: 1,
                        fit: FlexFit.tight,
                        child: SizedBox(
                          height: double.infinity,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateColor.resolveWith(
                                    (states) => Colors.red[400]!)),
                            onPressed: () {
                              meterName = '';
                              widget.filterAndUpdate(widget.allReadings.result);
                              stream.add(1);
                            },
                            child:  AutoSizeText(
                              StringsManager.reset.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
