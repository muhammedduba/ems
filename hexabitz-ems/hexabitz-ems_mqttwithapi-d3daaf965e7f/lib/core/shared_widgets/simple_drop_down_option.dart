import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/platform_svg.dart';
import 'package:flutter/material.dart';

import 'package:search_choices/search_choices.dart';

class SimpleDropDownOption extends StatefulWidget {
  final List<String> itemsOptions;
  final String? selectedItem;
  final Function(String) onSelected;
  final bool isCentered;
  final Color? borderColor;
  final Color? backgroundColor;
  final String defaultText;
  final Widget? icon;

  const SimpleDropDownOption(
      {Key? key,
      required this.itemsOptions,
      this.icon,
      this.borderColor,
      this.defaultText = '',
      this.backgroundColor,
      this.isCentered = false,
      this.selectedItem,
      required this.onSelected})
      : super(key: key);
  @override
  _SimpleDropDownOptionState createState() => _SimpleDropDownOptionState();
}

class _SimpleDropDownOptionState extends State<SimpleDropDownOption> {
  late List<String> itemsOptions;
  String selectedItem = '';
  String errorText = '';

  @override
  void initState() {
    super.initState();

    itemsOptions = widget.itemsOptions.toList();
    selectedItem = widget.selectedItem!;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border:
            Border(bottom: BorderSide(color: AppColors.darkGrey, width: 1.2)),
      ),
      child: Column(
        children: [
          SearchChoices.single(
            value: selectedItem,
            displayClearIcon: false,
            items: itemsOptions.map((e) {
              return DropdownMenuItem(
                child: Container(
                    alignment: widget.isCentered
                        ? Alignment.center
                        : Alignment.centerLeft,
                    child: Text(
                      e,
                      style: Theme.of(context).textTheme.bodyMedium,
                    )),
                value: e,
              );
            }).toList(),
            selectedValueWidgetFn: selectedItem.isEmpty
                ? null
                : (ctx) {
                    return Container(
                      alignment: widget.isCentered
                          ? Alignment.center
                          : Alignment.centerLeft,
                      child: AutoSizeText(
                        selectedItem,
                        maxLines: 1,
                        minFontSize: 4,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .apply(color: AppColors.accentColor),
                      ),
                    );
                  },
            onChanged: (value) {
              widget.onSelected(value);
              setState(() {
                selectedItem = value;
              });
            },
            isExpanded: true,
            hint: selectedItem.isNotEmpty
                ? null
                : Padding(
                    padding: const EdgeInsets.only(right: 50),
                    child: Text(widget.defaultText,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .apply(color: AppColors.greyBlueBackground)),
                  ),
            underline: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  widget.icon ??
                      PlatformSvg.asset(
                          'assets/icons/globe, global, browser, world, economy.svg',
                          color: AppColors.black),
                ],
              ),
            ),
            icon: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.darkGrey,
              ),
            ),
          ),
          SizedBox(
            height: 0,
            child: TextFormField(
              enabled: false,
              decoration: const InputDecoration(
                border: InputBorder.none,
              ),
              validator: (v) {
                //print(widget.selectedItem);
                if (widget.selectedItem == null || widget.selectedItem == '') {
                  setState(() {
                    errorText = StringsManager.this_field_is_required.tr();
                  });
                  return widget.selectedItem == null
                      ? StringsManager.this_field_is_required.tr()
                      : null;
                } else {
                  setState(() {
                    errorText = '';
                  });
                  return null;
                }
              },
            ),
          ),
          Visibility(
            visible: errorText.isNotEmpty,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 1.2,
                    color: const Color(0xFFD63C3C),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                   Text(
                    StringsManager.this_field_is_required.tr(),
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFD63C3C),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
