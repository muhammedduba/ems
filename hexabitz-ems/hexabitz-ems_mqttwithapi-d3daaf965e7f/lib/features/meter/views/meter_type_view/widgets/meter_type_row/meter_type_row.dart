import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/bloc/meter_type_bloc/meter_type_bloc.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/strings_manager/strings_manager.dart';

class MeterTypeRow extends StatefulWidget {
  const MeterTypeRow({required this.hight, required this.viewContext});
  final double hight;
  final BuildContext viewContext;
  @override
  State<MeterTypeRow> createState() => _MeterTypeRowState();
}

class _MeterTypeRowState extends State<MeterTypeRow> {
  TextEditingController _meterTypeNameController = TextEditingController();

  void setMeterTypeData() {
    var meterTypeName = _meterTypeNameController.text;
    var meterTypeModel = MeterTypeModel(0, meterTypeName);
    BlocProvider.of<MeterTypeBloc>(widget.viewContext)
        .add(SetMeterTypeData(meterTypeModel: meterTypeModel));
  }

  @override
  void initState() {
    super.initState();
    _meterTypeNameController = TextEditingController();
  }

  @override
  void dispose() {
    _meterTypeNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return SizedBox(
      height: widget.hight,
      child: Card(
        child: Flex(
          direction: Axis.vertical,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 1,
              child: ListTile(
                dense: true,
                leading:  SizedBox(
                  width: 180,
                  child: AutoSizeText(
                    StringsManager.name_with_two_dots.tr(),
                    style:
                        TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
                  ),
                ),
                title: SizedBox(
                  height: 35,
                  width: 250,
                  child: TextField(
                    textAlignVertical: TextAlignVertical.center,
                    maxLines: 1,
                    controller: _meterTypeNameController,
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.fromLTRB(5.0, 1.0, 5.0, 1.0),
                      isDense: false,
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                      ),
                      suffixIcon: _meterTypeNameController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              splashRadius: 25,
                              onPressed: () {
                                setState(() {
                                  _meterTypeNameController.clear();
                                });
                              },
                            )
                          : null,
                    ),
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Column(
                  children: [
                    const Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          child:  Text(StringsManager.ok.tr(),
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18)),
                          onPressed: () {
                            setMeterTypeData();
                            Navigator.pop(context);
                          },
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        ElevatedButton(
                          child:  Text(StringsManager.cancel.tr(),
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18)),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
