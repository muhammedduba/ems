import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class DataGridPager extends StatefulWidget {
  const DataGridPager(
      this.dataSource, this.dataCount, this.getPageIndex, this.getPageCount);
  final GridDataSource dataSource;
  final int dataCount;
  final Function getPageIndex;
  final Function getPageCount;
  @override
  State<DataGridPager> createState() => _DataGridPagerState();
}

class _DataGridPagerState extends State<DataGridPager> {
  int _rowsPerPage = 10;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // Refresh the grid after this frame; doing it during build asserts.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.dataSource.updateDataGridSource();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SfDataPagerTheme(
        data: SfDataPagerThemeData(
            itemBorderWidth: 1,
            itemColor: EmsColors.surface,
            backgroundColor: Colors.transparent,
            disabledItemColor: EmsColors.canvas,
            itemBorderColor: EmsColors.line,
            itemBorderRadius: BorderRadius.circular(EmsRadius.xs),
            selectedItemColor: EmsColors.brandDeep,
            selectedItemTextStyle: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700),
            itemTextStyle: const TextStyle(color: EmsColors.inkSoft),
            disabledItemTextStyle: const TextStyle(color: EmsColors.faint)),
        child: SfDataPager(
          key: widget.key,
          itemWidth: Responsive.isMobile(context) ? 36.0 : 40.0,
          itemHeight: 36,
          firstPageItemVisible: Responsive.isMobile(context) ? false : true,
          lastPageItemVisible: Responsive.isMobile(context) ? false : true,
          visibleItemsCount: 5,
          initialPageIndex: 0,
          availableRowsPerPage: const [10, 20, 60, 100, 200],
          navigationItemWidth: 40,
          navigationItemHeight: 36,
          delegate: widget.dataSource,
          itemPadding: const EdgeInsets.all(4.0),
          onRowsPerPageChanged: (int? rowsPerPage) {
            widget.getPageCount(rowsPerPage);
            setState(() {
              _rowsPerPage = rowsPerPage!;
              widget.dataSource.updateDataGridSource();
            });
          },
          onPageNavigationEnd: (int pageIndex) {
            widget.getPageIndex(pageIndex);
          },
          pageCount: ((widget.dataCount / _rowsPerPage).ceil()).toDouble(),
        ),
      ),
    );
  }
}
