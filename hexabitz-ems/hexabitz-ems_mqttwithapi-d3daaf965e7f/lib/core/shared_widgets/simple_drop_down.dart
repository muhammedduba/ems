import 'dart:async';

import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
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
            padding: const EdgeInsetsDirectional.only(start: 6),
            child: Text(
              group,
              overflow: TextOverflow.ellipsis,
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
    final hasLabel = widget.label?.isNotEmpty ?? false;
    final enabled = widget.enable;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0),
      child: Flex(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        direction: widget.isVertical ? Axis.vertical : Axis.horizontal,
        children: [
          if (hasLabel)
            Flexible(
              flex: 1,
              fit: FlexFit.loose,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 6, right: 6),
                child: Text(widget.label!, style: textTheme.labelMedium),
              ),
            ),
          Flexible(
            flex: 1,
            fit: FlexFit.loose,
            child: AnimatedContainer(
              duration: EmsMotion.base,
              curve: EmsMotion.settle,
              height: 44,
              padding: const EdgeInsetsDirectional.only(start: 4, end: 6),
              decoration: BoxDecoration(
                color: enabled ? EmsColors.surfaceSunk : EmsColors.canvas,
                borderRadius: EmsRadius.field,
                border: Border.all(
                    color: enabled ? EmsColors.line : EmsColors.line.withValues(alpha: .6)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  elevation: 3,
                  isExpanded: true,
                  borderRadius: BorderRadius.circular(12),
                  dropdownColor: EmsColors.surface,
                  menuMaxHeight: 420,
                  icon: Icon(Icons.expand_more_rounded,
                      color: enabled ? EmsColors.muted : EmsColors.lineStrong),
                  style: textTheme.bodyMedium?.copyWith(color: EmsColors.ink),
                  hint: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 6),
                    child: Text(widget.defaultText,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(
                            color: enabled
                                ? EmsColors.faint
                                : EmsColors.lineStrong)),
                  ),
                  value: _currentGroup,
                  items: _dropDownMenuItems,
                  onChanged: enabled
                      ? (selectedValue) {
                          String val = selectedValue.toString();
                          widget.onSelected(val);
                          changedDropDownItem(val);
                        }
                      : null,
                ),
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
