import 'dart:async';

import 'package:ems/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SimpleDropDown extends StatefulWidget {
  final bool enable;
  final List<String> items;
  final String? selectedItem;
  final Function(String) onSelected;
  final String defaultText;
  final bool isVertical;
  final String? label;
  final StreamController<int>? stream;
  final TextEditingController? textEditingController;
  const SimpleDropDown(
      {Key? key,
      required this.items,
      required this.onSelected,
      this.selectedItem,
      this.defaultText = '',
      this.isVertical = true,
      this.label,
      this.enable = true,
      this.textEditingController,
      this.stream})
      : super(key: key);

  @override
  State<SimpleDropDown> createState() => _SimpleDropDownState();
}

class _SimpleDropDownState extends State<SimpleDropDown> {
  late List<DropdownMenuItem<String>> _dropDownMenuItems;
  late String? _currentGroup;

/*  @override
  void didUpdateWidget(covariant oldWidget) {
    if (widget.reset!) {
      _currentGroup = null;
      widget.reset != false;
      setState(() {});
    }
    super.didUpdateWidget(oldWidget);
  }*/

  @override
  void initState() {
    super.initState();
    _dropDownMenuItems = getDropDownMenuItems();
    _currentGroup = widget.selectedItem;
    widget.stream?.stream.listen((event) async {
      if (event == 1) {
        _currentGroup = null;
      }
      if (event == 2) {
        _dropDownMenuItems = getDropDownMenuItems();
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
      items.add(DropdownMenuItem(
          value: group,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              group,
            ),
          )));
    }
    return items;
  }

  void changedDropDownItem(String selectedGroup) {
    setState(() {
      //int newIndex = _groups.indexOf(selectedGroup);
      _currentGroup = selectedGroup;
      //setRegion(newIndex);
    });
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
                        .bodyLarge!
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
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: widget.enable ? Colors.white : const Color(0xffcbcaca),
                  border: Border.all(
                      color: widget.enable ? Colors.black45 : Colors.grey),
                ),
                child: DropdownButton(
                    elevation: 5,
                    alignment: AlignmentDirectional.center,
                    hint: (widget.selectedItem?.isNotEmpty ?? false)
                        ? null
                        : Padding(
                            padding: const EdgeInsets.only(right: 50, left: 8),
                            child: Text(widget.defaultText,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .apply(color: AppColors.greyBlueBackground)
                                    .copyWith(fontSize: 16)),
                          ),
                    underline: const SizedBox(),
                    value: _currentGroup,
                    items: _dropDownMenuItems,
                    isExpanded: true,
                    onChanged: widget.enable
                        ? (selectedValue) {
                            String val = selectedValue.toString();
                            widget.onSelected(val);
                            changedDropDownItem(val);
                          }
                        : null),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
/*                    dialogBox: false,
                    menuConstraints:
                        const BoxConstraints(maxHeight: 500, minHeight: 10),
                    padding: 0,
                    iconSize: 15,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .apply(color: AppColors.greyBlueBackground)
                        .copyWith(fontSize: 16),*/
