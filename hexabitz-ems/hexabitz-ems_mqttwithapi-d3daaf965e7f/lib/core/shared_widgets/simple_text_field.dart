import 'package:ems/core/design/ems_tokens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class SimpleTextField extends StatefulWidget {
  final TextEditingController? textEditingController;
  final String? textLabel;
  final String? hint;
  final bool isPasswordField;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final Function(String) onChanged;
  final Widget? icon;
  final bool enabled;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final Color color;

  const SimpleTextField(
      {Key? key,
      this.textEditingController,
      this.textLabel,
      this.hint,
      required this.isPasswordField,
      this.inputFormatters,
      this.validator,
      required this.onChanged,
      this.icon,
      this.textInputType,
      this.textInputAction,
      this.onFieldSubmitted,
      this.enabled = true,
      this.color = Colors.white,})
      : super(key: key);

  @override
  SimpleTextFieldState createState() => SimpleTextFieldState();
}

class SimpleTextFieldState extends State<SimpleTextField> {
  late Color focusedColor;

/*  String errorText;
  bool autoValidation;*/
  bool showErrorText = false;

  @override
  Widget build(BuildContext context) {
    final dark = widget.color != Colors.white;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: TextFormField(
        onFieldSubmitted: widget.onFieldSubmitted,
        controller: widget.textEditingController,
        inputFormatters: widget.inputFormatters,
        textInputAction: widget.textInputAction,
        onChanged: widget.onChanged,
        keyboardType: widget.textInputType,
        validator: widget.validator,
        enabled: widget.enabled,
        cursorColor: EmsColors.brandDeep,
        obscureText: widget.isPasswordField,
        style: Theme.of(context)
            .textTheme
            .bodyLarge
            ?.copyWith(color: EmsColors.ink, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: widget.hint,
          labelText: widget.textLabel,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          prefixIcon: widget.icon == null
              ? null
              : IconTheme(
                  data: IconThemeData(
                      color: dark ? widget.color : EmsColors.muted, size: 20),
                  child: widget.icon!,
                ),
        ),
      ),
    );
  }
}
