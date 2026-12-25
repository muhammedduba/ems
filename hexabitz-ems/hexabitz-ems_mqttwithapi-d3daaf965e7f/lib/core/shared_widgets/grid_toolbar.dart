import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/save_exel_file/save_file.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/shared_widgets/column_picker/column_picker_overlay.dart';
import 'package:ems/core/shared_widgets/search_bar.dart';
import 'package:ems/core/shared_widgets/table_button.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';

class GridToolbar extends StatefulWidget {
  const GridToolbar({
    required this.searchData,
    required this.searchResult,
    required this.columnPickerColumns,
    required this.newRowFunction,
    // required this.newRowColumns,
    // required this.isLabeled,
    // required this.addToDatabase,
    // this.labels = const [],
    required this.pageName,
    required this.getEXL,
    required this.refreshGrid,
    required this.refreshGridColumns,
    required this.refreshPageFunction,
    required this.fromGrid,
  });
  final List<dynamic> searchData;
  final List<dynamic> searchResult;
  final List<String> columnPickerColumns;
  //final List<RowEntry> newRowColumns;
  //final List<String> labels;
  final String pageName;
  final Function getEXL;
  final Function refreshGrid;
  final Function refreshGridColumns;
  final Function newRowFunction;
  final Function refreshPageFunction;
  final bool fromGrid;
  //final bool isLabeled;
  @override
  State<GridToolbar> createState() => _GridToolbarState();
}

class _GridToolbarState extends State<GridToolbar> {
  bool isLoading = false;
  bool _isAddable = true;
  final save = Save();

  @override
  void initState() {
    if (AppSettings.userType == 1) {
      _isAddable = true;
    } else {
      _isAddable = (BlocProvider.of<PermissionBloc>(context)
                  .rolesModelBloc
                  ?.result
                  ?.firstWhere(
                      (element) => element.roleId == AppSettings.userType))
              ?.contents
              ?.firstWhere((element) => element.contentName == _getRoleName())
              .canAdd ??
          true;
    }

    super.initState();
  }

  // downloadFile(String url) {
  //   dhtml.AnchorElement anchorElement = dhtml.AnchorElement(href: url);
  //   anchorElement.download =
  //       widget.pageName + 'exel' + DateTime.now().toString();
  //   anchorElement.click();
  // }

  String _getRoleName() {
    switch (widget.pageName) {
      case 'User':
        return 'Users';
      case 'Interface':
        return 'Interfaces';
      case 'Meter Type':
        return 'MeterTypes';
      case 'Meter':
        return 'Meters';
      case 'Parameter Group':
        return 'ParameterGroups';
      case 'Parameter':
        return 'Parameters';
      case 'Tag':
        return 'Tags';
      case 'Apartment':
        return 'Apartments';
      case 'Building':
        return 'Buildings';
      case 'City':
        return 'Cities';
      case 'Common Location':
        return 'CommonLocations';
      case 'DB':
        return 'DBs';
      case 'Floor':
        return 'Floors';
      case 'MDB':
        return 'MDBs';
      case 'Section':
        return 'Sections';
      case 'SMDB':
        return 'SMDBs';
    }
    return '';
  }

  Widget _getControlButton() {
    final mobile = Responsive.isMobile(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if ((widget.pageName != 'Meter Type' &&
                widget.pageName != 'Parameter') &&
            _isAddable)
          FilledButton.icon(
            onPressed: () => widget.newRowFunction(),
            icon: const Icon(Icons.add_rounded, size: 20),
            label: Text(mobile ? '' : StringsManager.new_.tr()),
            style: FilledButton.styleFrom(
              minimumSize: const Size(40, 40),
              padding: EdgeInsets.symmetric(horizontal: mobile ? 10 : 16),
            ),
          ),
        _SpinOnTap(
          onTap: () => widget.refreshPageFunction(),
          child: const Icon(Icons.refresh_rounded, color: EmsColors.brandDeep),
        ),
        TableButton(
          onPressedFunction: () {
            showColumnPickerOverlay(
                context,
                widget.columnPickerColumns,
                widget.refreshGridColumns,
                widget.pageName + '_visibility_List');
          },
          child: const FaIcon(
            FontAwesomeIcons.tableColumns,
            color: EmsColors.inkSoft,
            size: 16,
          ),
        ),
        Container(width: 1, height: 24, color: EmsColors.line),
        TableButton(
          onPressedFunction: () async {
            if (isLoading) return;
            late List<int> xlsxBytes;
            setState(() {
              isLoading = true;
            });
            await widget.getEXL().then((List<int> value) {
              setState(() {
                isLoading = false;
              });
              xlsxBytes = value;
            });
            save.save(xlsxBytes, widget.pageName);
          },
          child: AnimatedSwitcher(
            duration: EmsMotion.fast,
            child: isLoading
                ? const SizedBox.square(
                    key: ValueKey('l'),
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const FaIcon(
                    FontAwesomeIcons.solidFileExcel,
                    key: ValueKey('x'),
                    color: EmsColors.success,
                    size: 17,
                  ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final search = CustomSearchBar(
      searchData: widget.searchData,
      searchResult: widget.searchResult,
      refresh: widget.refreshGrid,
      fromGrid: widget.fromGrid,
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 16, 6),
      child: Responsive.isMobile(context)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                search,
                const SizedBox(height: 10),
                _getControlButton(),
              ],
            )
          : Row(
              children: [
                search,
                const Spacer(),
                _getControlButton(),
              ],
            ),
    );
  }
}

/// Icon button whose icon turns once, softly, each time it is pressed.
class _SpinOnTap extends StatefulWidget {
  const _SpinOnTap({required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;
  @override
  State<_SpinOnTap> createState() => _SpinOnTapState();
}

class _SpinOnTapState extends State<_SpinOnTap> {
  double _turns = 0;
  @override
  Widget build(BuildContext context) {
    return TableButton(
      onPressedFunction: () {
        setState(() => _turns += 1);
        widget.onTap();
      },
      child: AnimatedRotation(
        turns: _turns,
        duration: const Duration(milliseconds: 700),
        curve: EmsMotion.settle,
        child: widget.child,
      ),
    );
  }
}
