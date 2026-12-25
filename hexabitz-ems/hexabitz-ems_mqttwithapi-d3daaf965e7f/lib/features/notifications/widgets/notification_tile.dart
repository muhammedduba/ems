import 'package:easy_localization/easy_localization.dart';
import 'package:ems/features/notifications/models/notification_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/strings_manager/strings_manager.dart';

class NotificationTile extends StatefulWidget {
  const NotificationTile(
      {required this.notification, required this.markAsRead});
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
  final GlobalKey<TooltipState> tooltipkey = GlobalKey<TooltipState>();
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        tileColor: widget.notification.isRead! ? Colors.white : Colors.blue[50],
        isThreeLine: true,
        leading: Icon(
          Icons.notification_important,
          color: widget.notification.isRead! ? Colors.grey : Colors.green[600],
        ),
        title: RichText(
          text: TextSpan(
            text: '${widget.notification.alertTypeName} ${StringsManager.alert_with_two_dots.tr()} ',
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                text: widget.notification.alertType == 0
                    ? '${StringsManager.the_meter.tr()} ${widget.notification.meterName} ${StringsManager.is_overflown_by_the_value_of.tr()} '
                    : '${StringsManager.the_meter.tr()} ${widget.notification.meterName} ${StringsManager.has_a_communication_error.tr()}',
                style: const TextStyle(
                    fontWeight: FontWeight.w400, color: Colors.black),
              ),
              TextSpan(
                  text: widget.notification.alertType == 0
                      ? '${widget.notification.overflowValue}'
                      : '',
                  style: const TextStyle(
                      color: Colors.red, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        subtitle: Text(getNotificationDate(widget.notification.dateOfAlert!)),
        trailing: widget.notification.isRead == false
            ? SizedBox(
                child: Tooltip(
                  key: tooltipkey,
                  message: StringsManager.mark_as_read.tr(),
                  triggerMode: TooltipTriggerMode.manual,
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        widget.markAsRead(widget.notification.id);
                        widget.notification.isRead = true;
                      });
                    },
                    child: const Icon(
                      Icons.check,
                      color: Colors.green,
                    ),
                    onHover: (hovering) {
                      if (hovering) {}
                    },
                    // child: const Text('mark as read',
                    //     style: TextStyle(
                    //       fontSize: 18,
                    //       fontWeight: FontWeight.w600,
                    //       color: Colors.blue,
                    //     )),
                  ),
                ),
              )
            : const SizedBox(),
      ),
    );
  }
}
