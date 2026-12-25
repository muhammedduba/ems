import 'package:auto_size_text/auto_size_text.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TableButton extends StatelessWidget {
  final Function onPressedFunction;
  final String label;
  final Widget child;
  final Color? color;
  //final  child;
  const TableButton(
      {Key? key,
      required this.onPressedFunction,
      required this.child,
      this.label = '',
      this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Responsive.isMobile(context) ? 30 : 40,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(
            Radius.circular(5),
          ),
          border: Border.all(color: Colors.black26),
        ),
        child: MaterialButton(
          color: color,
          minWidth: 10.w,
          onPressed: () {
            onPressedFunction();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              child,
              if (label.isNotEmpty)
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 100.w,
                  ),
                  child: AutoSizeText(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.normal),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
