import 'package:ems/core/theme/app_colors.dart';
import 'package:expandable/expandable.dart';
import 'package:material_ui/material_ui.dart';

class SimpleExpandablePanel extends StatefulWidget {
  final Widget expanded;
  final Widget? header;
  final Widget? collapsed;
  final ExpandableThemeData? themeData;
  final String title;
  const SimpleExpandablePanel(
      {Key? key,
      required this.expanded,
      this.themeData,
      this.header,
      this.collapsed,
      required this.title})
      : super(key: key);

  @override
  State<SimpleExpandablePanel> createState() => _SimpleExpandablePanelState();
}

class _SimpleExpandablePanelState extends State<SimpleExpandablePanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int currentValue = -1;
  late Animation<double> tween;
  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    tween = Tween(begin: 0.0, end: 0.5).animate(_controller);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExpandableNotifier(
      child: Builder(builder: (context) {
        ExpandableController expandableController =
            ExpandableController.of(context, required: true)!;

        if (expandableController.expanded) {
          tween = Tween(begin: 0.0, end: 0.5).animate(_controller);
          currentValue = 1;
        } else {
          if (currentValue != -1) {
            tween = Tween(begin: 0.5, end: 0.0).animate(_controller);
            currentValue = 0;
          }
        }
        if (currentValue != -1 && !_controller.isAnimating) {
          if (_controller.isCompleted) {
            _controller.reset();
          }
          _controller.forward();
        }
        return Card(
          elevation: 5,
          child: ExpandablePanel(
            controller: expandableController,
            theme: widget.themeData ??
                const ExpandableThemeData(
                    hasIcon: false,
                    fadeCurve: Curves.decelerate,
                    sizeCurve: Curves.decelerate,
                    animationDuration: Duration(milliseconds: 500)),
            header: widget.header ??
                Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blueAccent),
                      color: AppColors.primaryColor,
                      borderRadius: expandableController.expanded
                          ? const BorderRadius.only(
                              topLeft: Radius.circular(5.0),
                              topRight: Radius.circular(
                                  5.0) //                 <--- border radius here
                              )
                          : const BorderRadius.all(Radius.circular(
                                  5.0) //                 <--- border radius here
                              ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.title,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge!
                                .copyWith(fontSize: 16, color: Colors.white)),
                        RotationTransition(
                          turns: tween,
                          child: const Icon(Icons.expand_less, size: 30),
                        ),
                      ],
                    )),
            collapsed: widget.collapsed ?? const SizedBox(),
            expanded: widget.expanded,
          ),
        );
      }),
    );
  }
}
