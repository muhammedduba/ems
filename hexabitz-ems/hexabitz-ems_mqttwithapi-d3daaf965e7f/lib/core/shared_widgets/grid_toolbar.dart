import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/save_exel_file/save_file.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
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

  Future<String?> getPath() async {
    String? selectedDirectory = await FilePicker.platform.saveFile(
        fileName: 'new file',
        allowedExtensions: ['.xlsx'],
        type: FileType.custom);

    if (selectedDirectory == null) {
      // User canceled the picker
    }
    return selectedDirectory;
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
    return Row(
      children: [
        if ((widget.pageName != 'Meter Type' &&
                widget.pageName != 'Parameter') &&
            _isAddable)
          Padding(
            padding: const EdgeInsets.only(right: 7),
            child: TableButton(
              child: const Icon(Icons.add_outlined, color: Colors.green),
              label: Responsive.isMobile(context)
                  ? ""
                  : '${StringsManager.new_.tr()} ',
              onPressedFunction: () {
                widget.newRowFunction();
              },
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(right: 7),
          child: TableButton(
            onPressedFunction: widget.refreshPageFunction,
            child: const Icon(
              Icons.refresh_rounded,
              color: Colors.blue,
            ),
          ),
        ),
        TableButton(
          onPressedFunction: () {
            showColumnPickerOverlay(
                context,
                widget.columnPickerColumns,
                widget.refreshGridColumns,
                widget.pageName + '_visibility_List');
          },
          child: const Icon(
            FontAwesomeIcons.tableColumns,
            color: Colors.black54,
          ),
        ),
        SizedBox(
          height: 30.h,
          child: const VerticalDivider(
            color: Colors.black26,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 7),
          child: TableButton(
            onPressedFunction: () async {
              late List<int> xlsxBytes;
              String? path;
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
              // if (kIsWeb) {
              //   //running on the web!
              //   print('on web');
              //   //path = await _localPath;
              //   //await File(path + '.xlsx').writeAsBytes(xlsxBytes);
              //   final content = base64Encode(xlsxBytes);
              //   final anchor = dhtml.AnchorElement(
              //       href:
              //           "data:application/octet-stream;charset=utf-16le;base64,$content")
              //     ..setAttribute("download", "file.xlsx")
              //     ..click();
              //   //downloadFile(path);
              // } else if (Platform.isIOS || Platform.isAndroid) {
              //   Directory tempDir = await getTemporaryDirectory();
              //   String tempPath = tempDir.path;
              //   path = '$tempPath/file.xlsx';
              //   final file = await File(path).create();
              //   await file.writeAsBytes(xlsxBytes);
              //   await Share.shareFiles(
              //     [path],
              //     //  mimeTypes: ["image/png"],
              //   );
              // } else {
              //   //NOT running on the web! You can check for additional platforms here.
              //   print('not web');
              //   path = await getPath();
              //   await File(path! + '.xlsx').writeAsBytes(xlsxBytes);
              // }
            },
            child: const Icon(
              FontAwesomeIcons.solidFileExcel,
              color: Colors.green,
              size: 25,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 5.0.h),
      child: Responsive.isMobile(context)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: CustomSearchBar(
                    searchData: widget.searchData,
                    searchResult: widget.searchResult,
                    refresh: widget.refreshGrid,
                    fromGrid: widget.fromGrid,
                  ),
                ),
                _getControlButton()
              ],
            )
          : Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: CustomSearchBar(
                    searchData: widget.searchData,
                    searchResult: widget.searchResult,
                    refresh: widget.refreshGrid,
                    fromGrid: widget.fromGrid,
                  ),
                ),
                _getControlButton()
              ],
            ),
    );
  }
}
