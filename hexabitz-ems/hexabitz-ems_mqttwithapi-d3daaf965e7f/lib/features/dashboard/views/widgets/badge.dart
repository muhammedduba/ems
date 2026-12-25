import 'package:ems/features/dashboard/blocs/dashboard_bloc/dashboard_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BadgeWidget extends StatefulWidget {
  const BadgeWidget({
    Key? key,
    required this.child,
  }) : super(key: key);

  final Widget child;

  @override
  State<BadgeWidget> createState() => _BadgeWidgetState();
}

class _BadgeWidgetState extends State<BadgeWidget> {
  String value = '0';

  @override
  Widget build(BuildContext context) {
    return BlocListener(
      bloc: BlocProvider.of<DashboardBloc>(context),
      listener: (context, state) {
        if (state is DashboardLoaded) {
          setState(() {
            if (int.parse(value) >= 100) {
              value = '+99';
            } else {
              value =
                  state.adminDashboard?.alertMessagesCount.toString() ?? '0';
            }
          });
        }
      },
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          widget.child,
          PositionedDirectional(
            end: 2,
            top: 4,
            child: IgnorePointer(
              child: AnimatedScale(
                scale: value == '0' ? 0 : 1,
                duration: EmsMotion.base,
                curve: EmsMotion.pop,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                    color: EmsColors.danger,
                    border: Border.all(color: EmsColors.canvas, width: 2),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.3,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
