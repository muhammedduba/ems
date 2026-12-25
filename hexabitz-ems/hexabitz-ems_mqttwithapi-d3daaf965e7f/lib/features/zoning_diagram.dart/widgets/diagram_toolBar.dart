import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/design/ems_buttons.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';

class DiagramToolbar extends StatefulWidget {
  const DiagramToolbar({required this.drawDiagram});
  final Function drawDiagram;
  @override
  State<DiagramToolbar> createState() => _DiagramToolbarState();
}

class _DiagramToolbarState extends State<DiagramToolbar> {
  List<String> modeItems = [StringsManager.electrical_hierarchy.tr(), StringsManager.physical_hierarchy.tr()];
  late String currentMode;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    currentMode = modeItems[0];
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 400,
      child: DecoratedBox(
        decoration: const BoxDecoration(),
        child: Padding(
          padding: EdgeInsets.zero,
          child: Flex(
            direction: Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 3,
                child: SimpleDropDown(
                    defaultText: StringsManager.electrical_hierarchy.tr(),
                    items:  [StringsManager.electrical_hierarchy.tr(), StringsManager.physical_hierarchy.tr()],
                    onSelected: (value) {
                      currentMode = value;
                    }),
              ),
              Flexible(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4.0),
                  child: ElevatedButton(
                    style: EmsButtons.solid(EmsColors.brandDeep),
                    onPressed: () {
                      widget.drawDiagram(currentMode);
                    },
                    child:  AutoSizeText(
                      StringsManager.view_diagram.tr(),
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
