import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

/// Date and time field: tap to pick a day, then a time; the clear button
/// empties it. Same inputs and callbacks as the old DateTimeField version.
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
  static final DateFormat _format = DateFormat("yyyy-MM-dd HH:mm");
  late final TextEditingController _controller =
      widget.textEditingController ?? TextEditingController();
  DateTime? _value;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onText);
    _value = _tryParse(_controller.text);
  }

  void _onText() {
    if (mounted) setState(() => _value = _tryParse(_controller.text));
  }

  DateTime? _tryParse(String s) {
    try {
      return s.isEmpty ? null : _format.parse(s);
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onText);
    if (widget.textEditingController == null) _controller.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    if (!widget.enable) return;
    final first = widget.startDatetime ?? DateTime(2000);
    final last = widget.endDatetime ?? DateTime(2100);
    var initial = widget.initialDate ?? _value ?? DateTime.now();
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(last)) initial = last;
    final date = await showDatePicker(
        context: context, firstDate: first, initialDate: initial, lastDate: last);
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_value ?? DateTime.now()),
    );
    final picked = time == null
        ? date
        : DateTime(date.year, date.month, date.day, time.hour, time.minute);
    _controller.text = _format.format(picked);
    widget.onSelected(picked);
  }

  void _clear() {
    _controller.clear();
    widget.onSelected(null);
  }

  @override
  Widget build(BuildContext context) {
    final hasLabel = widget.label?.isNotEmpty ?? false;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0),
      child: Flex(
        crossAxisAlignment: widget.isVertical
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        direction: widget.isVertical ? Axis.vertical : Axis.horizontal,
        children: [
          if (hasLabel)
            Flexible(
              flex: 1,
              fit: FlexFit.loose,
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: widget.isVertical ? 6 : 0,
                    right: widget.isVertical ? 0 : 8),
                child: Text(
                  widget.label!,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ),
          Flexible(
            flex: 1,
            fit: FlexFit.loose,
            child: SizedBox(
              height: 44,
              child: TextField(
                controller: _controller,
                readOnly: true,
                enabled: widget.enable,
                onTap: _pick,
                mouseCursor: SystemMouseCursors.click,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: widget.enable ? EmsColors.ink : EmsColors.muted),
                decoration: InputDecoration(
                  hintText: widget.defaultText.isEmpty ? null : widget.defaultText,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  prefixIcon: const Icon(Icons.calendar_month_rounded, size: 18),
                  suffixIcon: AnimatedSwitcher(
                    duration: EmsMotion.fast,
                    transitionBuilder: (c, a) =>
                        ScaleTransition(scale: a, child: FadeTransition(opacity: a, child: c)),
                    child: (_value != null && widget.enable)
                        ? IconButton(
                            key: const ValueKey('clear'),
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: _clear,
                          )
                        : const SizedBox(key: ValueKey('none'), width: 8),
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
