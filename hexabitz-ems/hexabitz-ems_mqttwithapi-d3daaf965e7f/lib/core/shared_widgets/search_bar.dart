import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({
    required this.searchData,
    required this.searchResult,
    required this.refresh,
    required this.fromGrid,
  });
  final List<dynamic> searchData;
  final List<dynamic> searchResult;
  final Function refresh;
  final bool fromGrid;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  TextEditingController _searchController = TextEditingController();
  String _searchText = "";
  void gridSearch() {
    widget.searchResult.clear();
    for (var i = 0; i < widget.searchData.length; i++) {
      if (widget.searchData[i].checkObjectMatch(_searchText)) {
        widget.searchResult.add(widget.searchData[i]);
      }
    }
    widget.refresh(widget.searchResult);
  }

  void normalSearch() {
    widget.searchResult.clear();
    for (var i = 0; i < widget.searchData.length; i++) {
      if (widget.searchData[i].contains(_searchText)) {
        widget.searchResult.add(widget.searchData[i]);
      }
    }
    widget.refresh(widget.searchResult);
  }

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return SizedBox(
      height: 40,
      width: Responsive.isMobile(context) ? 192 : 200,
      child: TextField(
        style: const TextStyle(height: 1.7),
        textAlignVertical: TextAlignVertical.center,
        maxLines: 1,
        controller: _searchController,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.fromLTRB(5.0, 1.0, 5.0, 1.0),
          isDense: true,
          labelText: StringsManager.search.tr(),
          hintText: StringsManager.search.tr(),
          prefixIcon: IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              if (widget.fromGrid) {
                gridSearch();
              } else {
                normalSearch();
              }
            },
          ),
          suffixIcon: _searchText.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                      widget.refresh(widget.searchData);
                    });
                  },
                )
              : null,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(5.0),
            ),
          ),
        ),
      ),
    );
  }
}
