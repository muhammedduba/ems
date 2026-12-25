import 'package:auto_size_text/auto_size_text.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RowTextfield extends StatefulWidget {
  const RowTextfield({
    required this.controller,
    required this.label,
    required this.parentContext,
    required this.validator,
    this.hint,
    this.inputFormatters,
    this.isEnabled = true,
  });
  final TextEditingController controller;
  final String label;
  final BuildContext parentContext;
  final String? Function(String?)? validator;
  final String? hint;
  final List<TextInputFormatter>? inputFormatters;
  final bool isEnabled;
  @override
  State<RowTextfield> createState() => _RowTextfieldState();
}

class _RowTextfieldState extends State<RowTextfield> {
  String _textfieldText = "";

  void setMeterData() {}

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      setState(() {
        _textfieldText = widget.controller.text;
      });
    });
  }

  @override
  void dispose() {
   // widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(widget.parentContext);
    return ListTile(
      dense: true,
      leading: SizedBox(
        width: 180,
        child: AutoSizeText(
          widget.label,
          style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
        ),
      ),
      title: SizedBox(
        width: 250,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.isEnabled ? Colors.white : Colors.grey[300],
          ),
          child: TextFormField(
            enabled: widget.isEnabled,
            validator: widget.isEnabled ? widget.validator : null,
            inputFormatters: widget.inputFormatters,
            textAlignVertical: TextAlignVertical.center,
            maxLines: 1,
            controller: widget.controller,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.fromLTRB(5.0, 0, 5.0, 0),
              isDense: false,
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(5.0),
                ),
              ),
              hintText: widget.hint,
              suffixIcon: _textfieldText.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      splashRadius: 25,
                      onPressed: () {
                        setState(() {
                          widget.controller.clear();
                        });
                      },
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
