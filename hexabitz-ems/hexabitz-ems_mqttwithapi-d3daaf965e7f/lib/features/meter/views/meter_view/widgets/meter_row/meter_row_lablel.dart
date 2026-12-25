import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MeterRowLabel extends StatelessWidget {
  const MeterRowLabel({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0.w, vertical: 0.0),
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xffd99000),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 0.0),
          child: const Divider(
            color: Colors.lightBlue,
            thickness: 1.5,
          ),
        )
      ],
    );
  }
}
