import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/dashboard/models/MyData.dart';
import 'package:ems/features/dashboard/views/my_info_card.dart';
import 'package:material_ui/material_ui.dart';

class MyFiles extends StatelessWidget {
  MyFiles({Key? key, required this.typeOfTheme}) : super(key: key);
  int typeOfTheme;

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EmsEntrance(
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 14),
            child: Text(
              StringsManager.information.tr(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        (typeOfTheme == 2)
            ? FileInfoCardGridView(
                crossAxisCount: 1,
              )
            : FileInfoCardGridView(
                crossAxisCount: 4,
              )
      ],
    );
  }
}

class FileInfoCardGridView extends StatelessWidget {
  FileInfoCardGridView({
    Key? key,
    this.crossAxisCount = 4,
    this.childAspectRatio = 1,
  }) : super(key: key);

  final int crossAxisCount;
  final double childAspectRatio;
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      controller: _scrollController,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: demoMyData.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: Responsive.isMobile(context) ? 2 : crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: childAspectRatio,
          mainAxisExtent: Responsive.isMobile(context) ? 190 : 200),
      itemBuilder: (context, index) => EmsEntrance(
        index: index + 1,
        offset: const Offset(0, 22),
        scale: 0.96,
        child: InfoCard(cardInfo: demoMyData[index]),
      ),
    );
  }
}
