import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_form.dart';
import 'package:ems/core/design/ems_tokens.dart';

class RowDropdown extends StatefulWidget {
  RowDropdown({
    Key? key,
    required this.label,
    required this.items,
    required this.onSelect,
    this.startIndex = 0,
    this.disable = false,
    this.stream,
    this.getNewItems,
  }) : super(key: key);
  final String label;
  final List<String> items;
  final Function onSelect;
  Function? getNewItems;
  final int startIndex;
  final bool disable;
  final StreamController<int>? stream;

  @override
  State<RowDropdown> createState() => _RowDropdownState();
}

class _RowDropdownState extends State<RowDropdown> {
  late List<DropdownMenuItem<String>> _dropDownMenuItems;
  late String? _currentGroup;
  late List<String> tempItems;
  @override
  void initState() {
    super.initState();
    tempItems = widget.items.isEmpty ? [StringsManager.non.tr()] : widget.items;
    _dropDownMenuItems = getDropDownMenuItems();
    _currentGroup = widget.startIndex == -1
        ? _dropDownMenuItems[0].value!
        : _dropDownMenuItems[widget.startIndex].value!;
    widget.stream?.stream.listen((event) async {
      if (event == 1) {
        _currentGroup = null;
      }
      if (event == 2) {
        _dropDownMenuItems.clear();
        if (widget.label == StringsManager.ipv4_with_two_dots.tr()) {
          List<String> newItems = widget.getNewItems!();
          _dropDownMenuItems = getNewDropDownMenuItems(newItems);
        } else {
          _dropDownMenuItems = getDropDownMenuItems();
        }
        if (!widget.items.contains(_currentGroup) &&
            _currentGroup != null &&
            widget.items.isNotEmpty) {
          _currentGroup = widget.items.first;
        }
        setState(() {});
      }
    });
  }

  List<DropdownMenuItem<String>> getDropDownMenuItems() {
    List<DropdownMenuItem<String>> items = [];
    for (String group in widget.items) {
      items.add(
        DropdownMenuItem(
          value: group,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              group,
            ),
          ),
        ),
      );
    }
    return items;
  }

  List<DropdownMenuItem<String>> getNewDropDownMenuItems(
      List<String> newItems) {
    List<DropdownMenuItem<String>> items = [];
    for (String group in newItems) {
      items.add(
        DropdownMenuItem(
          value: group,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              group,
            ),
          ),
        ),
      );
    }
    setState(() {
      _currentGroup = items[0].value!;
    });
    return items;
  }

  void changedDropDownItem(String selectedGroup) {
    widget.onSelect(selectedGroup);
    setState(() {
      _currentGroup = selectedGroup;
    });
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    final enabled = !(widget.disable || widget.startIndex == -1);
    return EmsFieldRow(
      label: widget.label,
      child: Container(
        height: 44,
        padding: const EdgeInsetsDirectional.only(start: 4, end: 8),
        decoration: BoxDecoration(
          color: enabled ? EmsColors.surfaceSunk : EmsColors.canvas,
          border: Border.all(color: EmsColors.line),
          borderRadius: EmsRadius.field,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton(
              isExpanded: true,
              borderRadius: BorderRadius.circular(EmsRadius.md),
              dropdownColor: EmsColors.surface,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: enabled ? EmsColors.ink : EmsColors.muted),
              value: _currentGroup,
              items: _dropDownMenuItems,
              onChanged: widget.disable
                  ? null
                  : widget.startIndex == -1
                      ? null
                      : (selectedValue) {
                          String val = selectedValue.toString();
                          changedDropDownItem(val);
                        }),
        ),
      ),
    );
  }
}
