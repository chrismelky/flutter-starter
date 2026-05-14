import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppTextareaField extends StatelessWidget {
  final String name;
  final String? label;
  final String? hint;
  final int minLines;
  final int maxLines;
  final int? maxLength;
  final List<String? Function(String?)>? validators;
  final bool enabled;

  const AppTextareaField({
    super.key,
    required this.name,
    this.label,
    this.hint = 'Enter notes...',
    this.minLines = 3,
    this.maxLines = 5,
    this.maxLength,
    this.validators,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: name,
      enabled: enabled,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      validator: validators != null
          ? (value) {
              for (final v in validators!) {
                final error = v(value);
                if (error != null) return error;
              }
              return null;
            }
          : null,
      decoration: InputTheme.decoration(
        label: label,
        hint: hint,
        enabled: enabled,
        counterText: maxLength != null ? null : '',
      ),
    );
  }
}
