import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loader.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/zoning/blocs/city_bloc/city_bloc.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CityRow extends StatefulWidget {
  const CityRow(
      {required this.hight,
      required this.viewContext,
      this.isEdit = false,
      this.city = const CityModel(0, '')});
  final double hight;
  final BuildContext viewContext;
  final bool isEdit;
  final CityModel city;
  @override
  State<CityRow> createState() => _CityRowState();
}

class _CityRowState extends State<CityRow> {
  TextEditingController _cityRowTextfieldController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  void setCityData() {
    if (_formkey.currentState!.validate()) {
      var cityId = widget.isEdit ? widget.city.id : 0;
      var cityName = _cityRowTextfieldController.text;
      var cityModel = CityModel(cityId, cityName);
      BlocProvider.of<CityBloc>(widget.viewContext).add(SetCityData(
        cityModel: cityModel,
      ));
    }
  }

  @override
  void initState() {
    super.initState();
    _cityRowTextfieldController = TextEditingController();
    _cityRowTextfieldController.text = widget.isEdit ? widget.city.name : '';
  }

  @override
  void dispose() {
    //  _cityRowTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Card(
      child: SizedBox(
        height: widget.hight - 7,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Card(
              margin: EdgeInsets.zero,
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
                  height: 75,
                  width: 250,
                  child: Form(
                    key: _formkey,
                    autovalidateMode: AutovalidateMode.always,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty || value == '') {
                          return StringsManager.this_field_cannot_be_empty.tr();
                        }
                        return null;
                      },
                      textAlignVertical: TextAlignVertical.center,
                      maxLines: 1,
                      controller: _cityRowTextfieldController,
                      decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.fromLTRB(5.0, 1.0, 5.0, 1.0),
                        isDense: false,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(5.0),
                          ),
                        ),
                        suffixIcon: _cityRowTextfieldController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                splashRadius: 25,
                                onPressed: () {
                                  setState(() {
                                    _cityRowTextfieldController.clear();
                                  });
                                },
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<CityBloc>(widget.viewContext),
                listener: (context, CityState state) {
                  if (state is CityLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<CityBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is CityLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is CityLoadError) {
                      return SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 12),
                          child: Flex(
                            direction: Responsive.isMobile(context)
                                ? Axis.vertical
                                : Axis.horizontal,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 150,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: AutoSizeText(
                                    state.error.msg,
                                    style: TextStyle(
                                        color: Colors.red[600],
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              SizedBox(
                                  width: 150,
                                  child: RowButtomWidget(
                                      addFunction: setCityData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setCityData),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
