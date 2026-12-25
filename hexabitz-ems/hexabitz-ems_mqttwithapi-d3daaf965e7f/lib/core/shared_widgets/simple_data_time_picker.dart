import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class SimpleDataTimePicker extends StatefulWidget {
  final bool enable;
  final Function(DateTime?) onSelected;
  final String defaultText;
  final bool isVertical;
  final String? label;
  final DateTime? startDatetime;
  final DateTime? endDatetime;
  final DateTime? initialDate;
  final TextEditingController? textEditingController;
  const SimpleDataTimePicker(
      {Key? key,
      required this.onSelected,
      this.defaultText = '',
      this.isVertical = true,
      this.label,
      this.enable = true,
      this.startDatetime,
      this.endDatetime,
      this.initialDate,
      this.textEditingController})
      : super(key: key);

  @override
  State<SimpleDataTimePicker> createState() => _SimpleDataTimePickerState();
}

class _SimpleDataTimePickerState extends State<SimpleDataTimePicker> {
  ColorScheme colorScheme = ColorScheme(
      background: AppColors.white,
      primary: AppColors.appBarColor,
      secondary: const Color.fromRGBO(44, 84, 162, 1),
      primaryContainer: AppColors.primaryColor,
      onBackground: AppColors.white,
      onPrimary: AppColors.white,
      onSurface: Colors.black,
      onSecondary: AppColors.white,
      onError: Colors.red,
      secondaryContainer: AppColors.white,
      surface: AppColors.white,
      error: Colors.red,
      brightness: Brightness.light);
  TextTheme textTheme = TextTheme(
      headline1: TextStyle(
          fontSize: 28.0, fontWeight: FontWeight.w700, color: AppColors.black),
      headline2: TextStyle(
          fontSize: 24.0, fontWeight: FontWeight.bold, color: AppColors.black),
      headline3: TextStyle(
          fontSize: 21.0, fontWeight: FontWeight.bold, color: AppColors.black),
      headline4: TextStyle(
          fontSize: 28.0, fontWeight: FontWeight.bold, color: AppColors.black),
      headline5: TextStyle(
          fontSize: 14.0, fontWeight: FontWeight.bold, color: AppColors.black),
      headline6: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.normal,
          color: AppColors.black),
      caption: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.normal,
          color: AppColors.black),
      overline: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.normal,
          color: AppColors.black),
      bodyText1: TextStyle(
          fontSize: 19.0,
          fontWeight: FontWeight.normal,
          color: AppColors.black),
      bodyText2: TextStyle(
          fontSize: 14.0, fontWeight: FontWeight.w300, color: AppColors.black),
      button: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
          color: AppColors.buttonTextColor));

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0),
      child: Flex(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        direction: widget.isVertical ? Axis.vertical : Axis.horizontal,
        children: [
          (widget.label?.isNotEmpty ?? false)
              ? Flexible(
                  flex: 1,
                  fit: FlexFit.loose,
                  child: Text(
                    widget.label!,
                    style: Theme.of(context)
                        .textTheme
                        .bodyText1!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    textAlign: TextAlign.left,
                  ),
                )
              : const SizedBox(),
          (widget.label?.isNotEmpty ?? false)
              ? const SizedBox(
                  width: 5,
                )
              : const SizedBox(),
          Flexible(
            flex: 1,
            fit: FlexFit.loose,
            child: SizedBox(
              height: 30,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: widget.enable ? Colors.white : const Color(0xffcbcaca),
                  //  border: Border.all(color: Colors.black26),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 0, bottom: 0),
                  child: DateTimeField(
                    enabled: widget.enable,
                    style: const TextStyle(height: 1),
                    controller: widget.textEditingController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.calendar_month),
                      isDense: true,
                      enabled: widget.enable,
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.zero),
                        borderSide: BorderSide(
                          color: Colors.black45,
                          width: 1.0,
                        ),
                      ),
                      disabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.zero),
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: 1.0,
                        ),
                      ),
                    ),
                    format: DateFormat("yyyy-MM-dd HH:mm"),
                    onChanged: widget.onSelected,
                    onShowPicker: (context, currentValue) async {
                      final date = await showDatePicker(
                          context: context,
                          builder: (context, child) {
                            return Theme(
                              data: ThemeData.from(
                                  colorScheme: colorScheme,
                                  textTheme:
                                      textTheme), // This will change to light theme.
                              child: child!,
                            );
                          },
                          firstDate: widget.startDatetime!,
                          initialDate: widget.initialDate ?? DateTime.now(),
                          lastDate: widget.endDatetime!);
                      if (date != null) {
                        final time = await showTimePicker(
                          builder: (context, child) {
                            return Theme(
                              data: ThemeData.from(
                                  colorScheme: colorScheme,
                                  textTheme:
                                      textTheme), // This will change to light theme.
                              child: child!,
                            );
                          },
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(
                              currentValue ?? DateTime.now()),
                        );
                        return DateTimeField.combine(date, time);
                      } else {
                        return currentValue;
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
