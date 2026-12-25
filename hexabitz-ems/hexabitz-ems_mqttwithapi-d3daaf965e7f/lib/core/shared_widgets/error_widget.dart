import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import '../services/api/error_types.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';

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

    widget.header ??= errorTypeHeader[widget.type];
    widget.body ??= errorTypeMsg[widget.type];

    final unauthorized = widget.type == ErrorType.unauthorizedError;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: EmsEntrance(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: widget.backgroundColor ?? EmsColors.surface,
                borderRadius: BorderRadius.circular(EmsRadius.xl),
                border: Border.all(color: EmsColors.line),
                boxShadow: (widget.backgroundColor == Colors.transparent)
                    ? const []
                    : EmsShadows.card,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (widget.canClose)
                      Align(
                        alignment: AlignmentDirectional.topEnd,
                        child: IconButton(
                          onPressed: () {
                            if (widget.canClose) Navigator.of(context).pop();
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ),
                    EmsEntrance(
                      delay: const Duration(milliseconds: 140),
                      scale: 0.7,
                      offset: Offset.zero,
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: EmsColors.dangerSoft,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          unauthorized
                              ? Icons.lock_outline_rounded
                              : Icons.cloud_off_rounded,
                          color: EmsColors.danger,
                          size: 28,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.body ?? StringsManager.error_please_try_again.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: widget.textColor ?? EmsColors.inkSoft,
                          ),
                    ),
                    if (widget.tryAgainFunction != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: FilledButton.icon(
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: Text(StringsManager.try_again.tr()),
                          onPressed: () {
                            widget.tryAgainFunction!();
                            if (widget.type == ErrorType.unauthorizedError) {
                              StorageService().remove("token");
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.SPLASH_SCREEN_ROUTE,
                                  (Route<dynamic> route) => false);
                            }
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
