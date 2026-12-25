import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';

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

  void _run() {
    if (widget.fromGrid) {
      gridSearch();
    } else {
      normalSearch();
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = Responsive.isMobile(context);
    return AnimatedContainer(
      duration: EmsMotion.base,
      curve: EmsMotion.settle,
      height: 40,
      width: mobile ? 240 : (_searchText.isNotEmpty ? 300 : 260),
      child: TextField(
        textAlignVertical: TextAlignVertical.center,
        maxLines: 1,
        controller: _searchController,
        onSubmitted: (_) => _run(),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: EmsColors.ink),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          isDense: true,
          hintText: StringsManager.search.tr(),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(999)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(999),
              borderSide: const BorderSide(color: EmsColors.line)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(999),
              borderSide: const BorderSide(color: EmsColors.brand, width: 1.6)),
          prefixIcon: IconButton(
            icon: const Icon(Icons.search_rounded, size: 20),
            onPressed: _run,
          ),
          suffixIcon: AnimatedSwitcher(
            duration: EmsMotion.fast,
            transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
            child: _searchText.isNotEmpty
                ? IconButton(
                    key: const ValueKey('x'),
                    icon: const Icon(Icons.close_rounded, size: 18),
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        widget.refresh(widget.searchData);
                      });
                    },
                  )
                : const SizedBox(key: ValueKey('n')),
          ),
        ),
      ),
    );
  }
}
