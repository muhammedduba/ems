import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/strings_manager/strings_manager.dart';

class TagFilter extends StatefulWidget {
  const TagFilter(
      {required this.tags,
      required this.apartments,
      required this.allMeters,
      required this.filterAndUpdate});
  final TagsModel tags;
  final ApartmentsModel apartments;
  final Function filterAndUpdate;
  final MetersModel allMeters;
  @override
  State<TagFilter> createState() => _TagFilterState();
}

class _TagFilterState extends State<TagFilter> {
  String tagName = '';
  String apartmentName = '';
  String startDate = '';
  String endDate = '';
  Map<int, String> tags = <int, String>{};
  Map<int, String> apartments = <int, String>{};
  bool enableEndDateTime = false;
  bool enableDateGroup = false;
  DateTime startDateTime = DateTime.now();
  DateTime endDateTime = DateTime.now();
  StreamController<int> stream = StreamController.broadcast();

  TextEditingController endDateTimeTextEditingController =
      TextEditingController();
  TextEditingController startDateTimeTextEditingController =
      TextEditingController();

  void onchangeTagNameDropdown(String val) {
    tagName = val;
  }

  void onchangeApartmentNameDropdown(String val) {
    apartmentName = val;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tags = Map.fromIterables(widget.tags.result!.map((e) => e.id).toList(),
        widget.tags.result!.map((e) => e.name).toList());
    //tagName = tags.values.elementAt(0);

    apartments = Map.fromIterables(
        widget.apartments.result!.map((e) => e.id).toList(),
        widget.apartments.result!.map((e) => e.name).toList());
    //apartmentName = apartments.values.elementAt(0);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: SizedBox(
        height: Responsive.isMobile(context) ? 200 : 130,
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
                flex: 15,
                child: Flex(
                  direction: Axis.horizontal,
                  children: [
                    Flexible(
                      flex: 10,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 10.0.h),
                        child: Flex(
                          direction: Axis.vertical,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Flexible(
                                flex: 1,
                                child: SimpleDropDown(
                                  stream: stream,
                                  onSelected: onchangeApartmentNameDropdown,
                                  enable: true,
                                  defaultText: StringsManager.select_apartment_with_three_dots.tr(),
                                  label: StringsManager.apartment.tr(),
                                  items: apartments.values.toList(),
                                )),
                            Flexible(
                              flex: 1,
                              child: SimpleDropDown(
                                stream: stream,
                                onSelected: onchangeTagNameDropdown,
                                enable: true,
                                defaultText: StringsManager.select_tag_with_three_dots.tr(),
                                label: StringsManager.tags.tr(),
                                items: tags.values.toList(),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    // Flexible(
                    //   flex: 10,
                    //   child: Padding(
                    //     padding: EdgeInsets.only(bottom: 10.0.h),
                    //     child: Flex(
                    //       direction: Axis.vertical,
                    //       mainAxisAlignment: MainAxisAlignment.start,
                    //       children: [
                    //         Flexible(
                    //           flex: 1,
                    //           child: SimpleDataTimePicker(
                    //             textEditingController:
                    //                 startDateTimeTextEditingController,
                    //             onSelected: (value) {
                    //               if (value != null) {
                    //                 startDate = value.toIso8601String();
                    //                 startDateTime = value;
                    //                 enableEndDateTime = true;
                    //                 endDateTime =
                    //                     value.add(const Duration(days: 1));
                    //                 endDateTimeTextEditingController.clear();
                    //               }

                    //               setState(() {});
                    //             },
                    //             defaultText: 'Select Item...',
                    //             label: "Start Date-Time",
                    //             startDatetime: DateTime(2022),
                    //             endDatetime: DateTime(2050),
                    //           ),
                    //         ),
                    //         Flexible(
                    //           flex: 1,
                    //           child: SimpleDataTimePicker(
                    //             onSelected: (value) {
                    //               // print(value);
                    //               if (value != null) {
                    //                 endDate = value.toIso8601String();
                    //                 endDateTime = value;
                    //                 enableDateGroup = true;
                    //               }
                    //               setState(() {});
                    //             },
                    //             defaultText: 'Select Item...',
                    //             label: "End Date-Time",
                    //             startDatetime: startDateTime,
                    //             endDatetime: DateTime(2050),
                    //             initialDate: startDateTime,
                    //             enable: enableEndDateTime,
                    //             textEditingController:
                    //                 endDateTimeTextEditingController,
                    //           ),
                    //         )
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
              if (!Responsive.isMobile(context))
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.0.h),
                  child: const VerticalDivider(
                    color: Colors.black26,
                  ),
                ),
              Flexible(
                flex: Responsive.isMobile(context)
                    ? 10
                    : Responsive.isTablet(context)
                        ? 4
                        : 2,
                child: Padding(
                  padding: const EdgeInsets.only(
                      right: 5.0, top: 15.0, bottom: 15.0),
                  child: Flex(
                    direction: Responsive.isMobile(context)
                        ? Axis.horizontal
                        : Axis.vertical,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(left: 10, right: 3),
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateColor.resolveWith(
                                    (states) => Colors.blue[400]!)),
                            onPressed: () {
                              if ((tagName.isNotEmpty) &&
                                  (apartmentName.isNotEmpty)) {
                                var tagId = tags.keys.firstWhere(
                                    (element) => tags[element] == tagName);
                                var apartmentId = apartments.keys.firstWhere(
                                    (element) =>
                                        apartments[element] == apartmentName);
                                List<MeterModel> newSource = [];
                                for (var i = 0;
                                    i < widget.allMeters.result!.length;
                                    i++) {
                                  if (widget.allMeters.result![i].tagId ==
                                          tagId &&
                                      widget.allMeters.result![i].apartmentId ==
                                          apartmentId) {
                                    newSource.add(widget.allMeters.result![i]);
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
                              StringsManager.filter_by_tag.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                        width: 5,
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(left: 10, right: 3),
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateColor.resolveWith(
                                    (states) => Colors.red[400]!)),
                            onPressed: () {
                              tagName = '';
                              apartmentName = '';
                              widget.filterAndUpdate(widget.allMeters.result);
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
