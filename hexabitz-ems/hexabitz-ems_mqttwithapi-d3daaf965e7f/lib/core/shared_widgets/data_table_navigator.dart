import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DataTableNavigator extends StatefulWidget {
  const DataTableNavigator(this.nextPageFun);
  final Function nextPageFun;
  @override
  State<DataTableNavigator> createState() => _DataTableNavigatorState();
}

class _DataTableNavigatorState extends State<DataTableNavigator> {
  final List<String> _pRecordCount = ['50', '100', '500', '2500'];
  late List<DropdownMenuItem<String>> _dropDownMenuItems;
  late String _currentGroup;
  @override
  void initState() {
    super.initState();
    _dropDownMenuItems = getDropDownMenuItems();
    _currentGroup = _dropDownMenuItems[0].value!;
  }

  List<DropdownMenuItem<String>> getDropDownMenuItems() {
    List<DropdownMenuItem<String>> items = [];
    for (String group in _pRecordCount) {
      items.add(DropdownMenuItem(
          value: group,
          child: Text(
            group,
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
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
      child: SizedBox(
        height: 40.h,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Color(0xfff0f0f0),
          ),
          child: Row(
            children: [
              Padding(
                padding:
                    EdgeInsets.symmetric(vertical: 8.0.h, horizontal: 8.0.h),
                child: SizedBox(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black26),
                    ),
                    child: DropdownButton(
                        alignment: AlignmentDirectional.center,
                        underline: const SizedBox(),
                        value: _currentGroup,
                        items: _dropDownMenuItems,
                        onChanged: (selectedValue) {
                          String val = selectedValue.toString();
                          changedDropDownItem(val);
                        }),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.skip_previous_sharp,
                  color: Colors.blue,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.arrow_left_sharp,
                  color: Colors.blue,
                ),
              ),
               Text('${StringsManager.page.tr()} 1 / 1'),
              IconButton(
                onPressed: () {
                },
                icon: const Icon(
                  Icons.arrow_right_sharp,
                  color: Colors.blue,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.skip_next_sharp,
                  color: Colors.blue,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.repeat,
                  color: Colors.green,
                ),
              ),
              const Text('Showing 1 to 1 of 1 total records')
            ],
          ),
        ),
      ),
    );
  }
}
