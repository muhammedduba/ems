import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/search_bar.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ColumnPicker extends StatefulWidget {
  const ColumnPicker({
    required this.visibilitykey,
    required this.columns,
    required this.refresh,
    required this.closeOverlay,
  });
  final String visibilitykey;
  final List<String> columns;
  final Function refresh;
  final Function closeOverlay;
  @override
  State<ColumnPicker> createState() => _ColumnPickerState();
}

class _ColumnPickerState extends State<ColumnPicker> {
  final ScrollController _scrollController = ScrollController();
  List<bool> areEnabled = [];
  List<bool> tempVisibilty = [];
  List<String> searchResult = [];
  List<String> activeColumnList = [];
  void refresh(newActiveList) {
    setState(() {
      activeColumnList = newActiveList;
    });
  }

  void saveVisibilityList(List<bool> visibility) {
    List<String> stringVisibility =
        visibility.map((e) => e.toString()).toList();
    print(stringVisibility);
    StorageService().writeList(widget.visibilitykey, stringVisibility);
  }

  List<Widget> columnsCheckBoxGenerator() {
    List<Widget> checkBoxes = [];
    checkBoxes = activeColumnList
        .map(
          (e) => Column(
            children: [
              ListTile(
                leading: Checkbox(
                  activeColor: Colors.lightBlue,
                  value: areEnabled[widget.columns.indexOf(e)],
                  side: const BorderSide(color: Colors.black),
                  onChanged: (value) {
                    setState(() {
                      areEnabled[widget.columns.indexOf(e)] = value!;
                    });
                  },
                ),
                title: Text(
                  e,
                  style: const TextStyle(
                    fontSize: 16.0,
                  ),
                ),
              ),
              const Divider(
                color: Colors.black26,
              )
            ],
          ),
        )
        .toList();
    return checkBoxes;
  }

  Future<void> getVisibilityData() async {
    await StorageService().read(widget.visibilitykey).then((value) {
      print(widget.columns.length);
      if (value == null) {
        tempVisibilty.clear();
        for (var i = 0; i < widget.columns.length; i++) {
          tempVisibilty.add(true);
        }
        areEnabled = tempVisibilty;
      } else {
        List<String> temp = [];
        for (var i = 0; i < value.length; i++) {
          temp.add(value[i].toString());
        }
        areEnabled = temp.map((e) {
          if (e == 'true') {
            return true;
          } else {
            return false;
          }
        }).toList();
        print(areEnabled);
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    activeColumnList = widget.columns;
    getVisibilityData();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Card(
              child: SizedBox(
                  height: 40.h,
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: CustomSearchBar(
                        searchResult: searchResult,
                        searchData: widget.columns,
                        refresh: refresh,
                        fromGrid: false),
                  ))),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 280.h,
                child: DecoratedBox(
                  decoration: const BoxDecoration(),
                  child: Scrollbar(
                      thumbVisibility: true,
                      controller: _scrollController,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: areEnabled.isEmpty
                            ? FutureBuilder(
                                future: getVisibilityData(),
                                builder: (ctx, snapshot) {
                                  if (snapshot.connectionState ==
                                      ConnectionState.done) {
                                    return Column(
                                      children: columnsCheckBoxGenerator(),
                                    );
                                  } else {
                                    return SizedBox(
                                      height: 280.h,
                                      width: 150.w,
                                      child: const Center(
                                        child: LoadingScreen(),
                                      ),
                                    );
                                  }
                                },
                              )
                            : Column(
                                children: columnsCheckBoxGenerator(),
                              ),
                      )),
                ),
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: SizedBox(
                height: 40.h,
                width: double.infinity,
                child: ElevatedButton(
                  child:  Text(StringsManager.ok.tr(),
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                  onPressed: () {
                    saveVisibilityList(areEnabled);
                    widget.refresh(areEnabled);
                    widget.closeOverlay();
                  },
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
