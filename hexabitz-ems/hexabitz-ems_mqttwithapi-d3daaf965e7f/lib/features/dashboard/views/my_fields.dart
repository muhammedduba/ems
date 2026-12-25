import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/dashboard/models/MyData.dart';
import 'package:ems/features/dashboard/views/my_info_card.dart';
import 'package:flutter/material.dart';

class MyFiles extends StatelessWidget {
  MyFiles({Key? key, required this.typeOfTheme}) : super(key: key);
  int typeOfTheme;

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    getScreenSize(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          StringsManager.information.tr(),
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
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
          mainAxisExtent: 225),
      itemBuilder: (context, index) => InfoCard(cardInfo: demoMyData[index]),
    );
  }
}
