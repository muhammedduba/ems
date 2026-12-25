import 'dart:async';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:flutter/material.dart';

class SimpleDropDownMultiOption extends StatefulWidget {
  final List<String> itemsOptions;
  final String? selectedItem;
  final Function(List<String>) onSelected;
  final String defaultText;
  final StreamController<int>? stream;

  final bool isVertical;
  final String? label;
  final bool enable;

  const SimpleDropDownMultiOption(
      {Key? key,
      required this.itemsOptions,
      this.defaultText = '',
      this.selectedItem,
      this.isVertical = true,
      this.label,
      required this.onSelected,
      this.stream,
      this.enable = true})
      : super(key: key);

  @override
  _SimpleDropDownMultiOptionState createState() =>
      _SimpleDropDownMultiOptionState();
}

class _SimpleDropDownMultiOptionState extends State<SimpleDropDownMultiOption> {
  late List<String> itemsOptions;
  String selectedItem = '';
  String errorText = '';
  final _openDropDownProgKey = GlobalKey<DropdownSearchState<String>>();
  @override
  void initState() {
    itemsOptions = widget.itemsOptions.toList();
    selectedItem = '';
    widget.stream?.stream.listen((event) async {
      if (event == 1) {
        _openDropDownProgKey.currentState!.clear();
      }
      if (event == 3) {
        itemsOptions = widget.itemsOptions.toList();
        _openDropDownProgKey.currentState!.clear();
        // print('itemsOptions');
        //print(itemsOptions);
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0),
      child: Flex(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        direction: widget.isVertical ? Axis.vertical : Axis.horizontal,
        children: [
          (widget.label?.isNotEmpty ?? false)
              ? Flexible(
                  flex: 1,
                  fit: FlexFit.loose,
                  child: Text(
                    widget.label!,
                    style: Theme.of(context)
                        .textTheme
                        .bodyText1!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    textAlign: TextAlign.left,
                  ),
                )
              : const SizedBox(),
          (widget.label?.isNotEmpty ?? false)
              ? const SizedBox(
                  width: 5,
                )
              : const SizedBox(),
          Flexible(
            flex: 1,
            fit: FlexFit.loose,
            child: SizedBox(
              height: 30,
              child: DropdownSearch<String>.multiSelection(
                key: _openDropDownProgKey,
                items: itemsOptions,
                enabled: widget.enable,
                //selectedItems: test2,
                /*itemAsString: (x) {
                  return 'sss';
                },*/
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    fillColor:
                        widget.enable ? Colors.white : const Color(0xffcbcaca),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(0),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(0),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(0),
                      borderSide: const BorderSide(
                        color: Colors.black45,
                        width: 1.0,
                      ),
                    ),
                    // border: OutlineInputBorder(),
                    floatingLabelBehavior: FloatingLabelBehavior.never,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    filled: true,
                  ),
                ),
                dropdownBuilder:
                    (BuildContext context, List<String>? selectedItems) {
                  return Wrap(
                    alignment: WrapAlignment.start,
                    children: selectedItems!.map((e) {
                      return Container(
                        height: 25,
                        padding: const EdgeInsets.only(left: 8, right: 1),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 2, vertical: 1),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Theme.of(context).primaryColorLight,
                        ),
                        child: Responsive.isMobile(context)
                            ? _getWidgetForMobile(e)
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Container(
                                      constraints: BoxConstraints(
                                          maxWidth: MediaQuery.of(context)
                                                      .size
                                                      .width <
                                                  550
                                              ? 40
                                              : 70),
                                      child: Text(
                                        _selectedItemAsString(e),
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline1!
                                            .copyWith(fontSize: 14),
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: true,
                                      ),
                                    ),
                                  ),
                                  MaterialButton(
                                    height: 25,
                                    shape: const CircleBorder(),
                                    padding: const EdgeInsets.all(0),
                                    minWidth: 20,
                                    onPressed: () {
                                      _openDropDownProgKey.currentState
                                          ?.removeItem(e);
                                      setState(() {});
                                    },
                                    child: const Icon(
                                      Icons.close_outlined,
                                      size: 18,
                                    ),
                                  )
                                ],
                              ),
                      );
                    }).toList(),
                  );
                },
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (List<String>? i) {
                  if (i == null) {
                    return StringsManager.required_filed.tr();
                  }
                  return null;
                },

                popupProps: PopupPropsMultiSelection.menu(
                  onItemRemoved: (itemsSelected, newItem) {
                    _openDropDownProgKey.currentState
                        ?.changeSelectedItems(itemsSelected);
                  },
                  onItemAdded: (itemsSelected, newItem) {
                    _openDropDownProgKey.currentState
                        ?.changeSelectedItems(itemsSelected);
                  },
                  showSelectedItems: true,
                  showSearchBox: true,
                  fit: FlexFit.loose,
                  searchFieldProps: const TextFieldProps(
/*                    toolbarOptions: ToolbarOptions(
                        copy: true, selectAll: true, cut: true, paste: true),*/
                    enabled: true,
                  ),
                  disabledItemFn: (String s) {
                    //print(test2);
                    if (_openDropDownProgKey
                            .currentState!.getSelectedItems.length >
                        3) {
                      return !_openDropDownProgKey
                          .currentState!.getSelectedItems
                          .contains(s);
                      //return s.startsWith('I');
                    } else {
                      return false;
                    }

                    // return s.startsWith('I');
                  },
                ),

                onChanged: (x) {
                  widget.onSelected(x);
                },

/*                onBeforeChange: (x, y) async {
                  print("ddd");
                  print(x);
                  print("ddd");
                  print(y);
                  bool? res = await true;
                  return res;
                },*/

                ///******ok for here
                clearButtonProps: const ClearButtonProps(
                    isVisible: true,
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerRight),
                dropdownButtonProps: const DropdownButtonProps(
                    padding: EdgeInsets.zero,
                    iconSize: 28,
                    constraints: BoxConstraints(maxHeight: 28, maxWidth: 28),
                    alignment: Alignment.centerRight),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _selectedItemAsString(String e) {
    if (e.isEmpty) {
      return "";
    } else {
      return e.toString();
    }
  }

  Widget _getWidgetForMobile(String e) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Container(
            constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width < 550 ? 40 : 70),
            child: Text(
              _selectedItemAsString(e),
              style:
                  Theme.of(context).textTheme.headline1!.copyWith(fontSize: 8),
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
        ),
        SizedBox(
          width: 15,
          child: MaterialButton(
            height: 15,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(0),
            minWidth: 20,
            onPressed: () {
              _openDropDownProgKey.currentState?.removeItem(e);
              setState(() {});
            },
            child: const Icon(
              Icons.close_outlined,
              size: 14,
            ),
          ),
        )
      ],
    );
  }
}
