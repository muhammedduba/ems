import 'package:ems/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SimpleAppBar extends StatelessWidget {
  const SimpleAppBar({Key? key, required this.pageTitle}) : super(key: key);
  final String pageTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appBarColor,
      title: Text(
        pageTitle,
        style: Theme.of(context)
            .textTheme
            .displayLarge!
            .apply(color: AppColors.white),
      ),
      centerTitle: true,
      actions: [
        PopupMenuButton(
          onSelected: (value) {},
          icon: const Icon(Icons.more_vert),
          itemBuilder: (_) => [
            const PopupMenuItem(
              child: Text('Only favorits'),
            ),
            const PopupMenuItem(
              child: Text('All'),
            ),
          ],
        )
      ],
    );
  }
}
