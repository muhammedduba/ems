import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../services/api/error_types.dart';
import 'link_button.dart';

// ignore: must_be_immutable
class SimpleErrorWidget extends StatefulWidget {
  final ErrorType type;

  final Function? tryAgainFunction;
  final bool canClose;
  final Color? backgroundColor;
  final Color? textColor;
  String? header;

  String? body;

  SimpleErrorWidget(
      {Key? key,
      required this.type,
      this.tryAgainFunction,
      this.header,
      this.body,
      this.canClose = true,
      this.backgroundColor,
      this.textColor})
      : super(key: key);

  @override
  _SimpleErrorWidgetState createState() => _SimpleErrorWidgetState();
}

class _SimpleErrorWidgetState extends State<SimpleErrorWidget> {
  @override
  Widget build(BuildContext context) {
    print("TYPE ${widget.type}");

    widget.header ??= errorTypeHeader[widget.type];
    widget.body ??= errorTypeMsg[widget.type];

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Material(
          color: widget.backgroundColor ?? AppColors.white,
          elevation: (widget.backgroundColor != null)
              ? (widget.backgroundColor == Colors.transparent)
                  ? 0
                  : 5
              : 5,
          child: Container(
            decoration: const BoxDecoration(),
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: <Widget>[
                if (widget.canClose)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        GestureDetector(
                            onTap: () {
                              if (widget.canClose) Navigator.of(context).pop();
                            },
                            child: Icon(
                              Icons.close,
                              color: AppColors.darkGrey.withOpacity(0.5),
                            )),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    widget.body ?? StringsManager.error_please_try_again.tr(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .headline5!
                        .apply(
                          color: widget.textColor ?? AppColors.black,
                        )
                        .copyWith(fontSize: 18),
                  ),
                ),
                if (widget.tryAgainFunction != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16, top: 8),
                    child: LinkButton(
                      title: StringsManager.try_again.tr(),
                      textColor: Theme.of(context).primaryColor,
                      onPressed: () {
                        widget.tryAgainFunction!();
                        if (widget.type == ErrorType.unauthorizedError) {
                          StorageService().remove("token");
                          //StorageService().clear();
                          Navigator.of(context).pushNamedAndRemoveUntil(
                              AppRoutes.SPLASH_SCREEN_ROUTE,
                              (Route<dynamic> route) => false);
                        }
                      },
                    ),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
