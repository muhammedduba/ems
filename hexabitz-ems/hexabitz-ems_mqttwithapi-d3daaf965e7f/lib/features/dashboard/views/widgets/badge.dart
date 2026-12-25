import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/dashboard/blocs/dashboard_bloc/dashboard_bloc.dart';
import 'package:flutter/material.dart';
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
        alignment: Alignment.center,
        children: [
          widget.child,
          Positioned(
            right: Responsive.isMobile(context) ? 5 : 0,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(2.0),
              // color: Theme.of(context).accentColor,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                color: value == '0' ? Colors.transparent : Colors.red,
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: value == '0'
                      ? 0
                      : Responsive.isMobile(context)
                          ? 8
                          : 10,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
