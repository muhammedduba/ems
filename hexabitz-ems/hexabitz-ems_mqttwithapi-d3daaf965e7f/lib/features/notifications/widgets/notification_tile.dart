import 'package:easy_localization/easy_localization.dart';
import 'package:ems/features/notifications/models/notification_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';

import '../../../core/strings_manager/strings_manager.dart';

class NotificationTile extends StatefulWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.markAsRead,
  });
  final NotificationModel notification;
  final Function markAsRead;
  @override
  State<NotificationTile> createState() => _NotificationTileState();
}

String getNotificationDate(String dateTimeString) {
  // var temp = DateTime.tryParse(dateTimeString) ?? DateTime.now();
  // var dateTime =
  //     DateTime(temp.year, temp.month, temp.day, temp.hour, temp.minute);
  // String result = DateFormat('yyyy/MM/dd - hh:mm').format(dateTime);
  return dateTimeString ?? DateTime.now().toString();
}

class _NotificationTileState extends State<NotificationTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final n = widget.notification;
    final unread = !(n.isRead ?? true);
    final overflow = n.alertType == 0;
    final tone = overflow ? EmsColors.warning : EmsColors.danger;
    final base = Theme.of(context).textTheme.bodyMedium!;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: EmsMotion.base,
        curve: EmsMotion.settle,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 10, 14),
        decoration: BoxDecoration(
          color: unread
              ? Color.lerp(EmsColors.surface, EmsColors.brandSoft, .7)
              : (_hover ? EmsColors.surfaceHover : EmsColors.surface),
          borderRadius: BorderRadius.circular(EmsRadius.md),
          border: Border.all(
            color: unread
                ? EmsColors.brand.withValues(alpha: .25)
                : EmsColors.line,
          ),
          boxShadow: _hover ? EmsShadows.card : const [],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: EmsMotion.base,
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: (unread ? tone : EmsColors.muted).withValues(alpha: .12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                overflow
                    ? Icons.trending_up_rounded
                    : Icons.wifi_tethering_error_rounded,
                size: 20,
                color: unread ? tone : EmsColors.muted,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text:
                          '${n.alertTypeName} ${StringsManager.alert_with_two_dots.tr()} ',
                      style: base.copyWith(
                        fontWeight: FontWeight.w700,
                        color: EmsColors.ink,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: overflow
                              ? '${StringsManager.the_meter.tr()} ${n.meterName} ${StringsManager.is_overflown_by_the_value_of.tr()} '
                              : '${StringsManager.the_meter.tr()} ${n.meterName} ${StringsManager.has_a_communication_error.tr()}',
                          style: base.copyWith(
                            fontWeight: FontWeight.w400,
                            color: EmsColors.inkSoft,
                          ),
                        ),
                        TextSpan(
                          text: overflow ? '${n.overflowValue}' : '',
                          style: base.copyWith(
                            color: EmsColors.danger,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 14,
                        color: EmsColors.faint,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        getNotificationDate(n.dateOfAlert!),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AnimatedSwitcher(
              duration: EmsMotion.base,
              switchInCurve: EmsMotion.pop,
              transitionBuilder: (c, a) => ScaleTransition(
                scale: a,
                child: FadeTransition(opacity: a, child: c),
              ),
              child: unread
                  ? Tooltip(
                      key: const ValueKey('unread'),
                      message: StringsManager.mark_as_read.tr(),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            widget.markAsRead(n.id);
                            n.isRead = true;
                          });
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: EmsColors.success.withValues(
                            alpha: .12,
                          ),
                          foregroundColor: EmsColors.success,
                        ),
                        icon: const Icon(Icons.done_rounded, size: 20),
                      ),
                    )
                  : const SizedBox(key: ValueKey('read'), width: 40),
            ),
          ],
        ),
      ),
    );
  }
}
