import 'package:auto_size_text/auto_size_text.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_form.dart';
import 'package:ems/core/design/ems_tokens.dart';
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
    return EmsFieldRow(
      label: widget.label,
      child: TextFormField(
        enabled: widget.isEnabled,
        validator: widget.isEnabled ? widget.validator : null,
        inputFormatters: widget.inputFormatters,
        textAlignVertical: TextAlignVertical.center,
        maxLines: 1,
        controller: widget.controller,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: widget.isEnabled ? EmsColors.ink : EmsColors.muted),
        decoration: InputDecoration(
          hintText: widget.hint,
          fillColor: widget.isEnabled ? null : EmsColors.canvas,
          suffixIcon: _textfieldText.isNotEmpty && widget.isEnabled
              ? IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () {
                    setState(() {
                      widget.controller.clear();
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
