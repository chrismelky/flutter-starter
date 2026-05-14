import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppCheckboxField extends StatelessWidget {
  final String name;
  final String label;
  final bool initialValue;
  final bool enabled;
  final List<String? Function(bool?)>? validators;

  const AppCheckboxField({
    super.key,
    required this.name,
    required this.label,
    this.initialValue = false,
    this.enabled = true,
    this.validators,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderCheckbox(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      title: Text(
        label,
        style: const TextStyle(
          fontSize: InputTheme.fontSize,
          color: InputTheme.labelColor,
        ),
      ),
      activeColor: InputTheme.focusedBorderColor,
      validator: validators != null
          ? (value) {
              for (final v in validators!) {
                final error = v(value);
                if (error != null) return error;
              }
              return null;
            }
          : null,
      decoration: const InputDecoration(border: InputBorder.none),
    );
  }
}
