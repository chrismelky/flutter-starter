import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppDropdownField<T> extends StatelessWidget {
  final String name;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final List<DropdownMenuItem<T>> items;
  final List<String? Function(T?)>? validators;
  final bool enabled;
  final ValueChanged<T?>? onChanged;
  final T? initialValue;
  final bool allowClear;

  const AppDropdownField({
    super.key,
    required this.name,
    required this.items,
    this.label,
    this.hint = 'Select...',
    this.prefixIcon,
    this.validators,
    this.enabled = true,
    this.onChanged,
    this.initialValue,
    this.allowClear = true,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderDropdown<T>(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      items: items,
      onChanged: onChanged,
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
        prefixIcon:
            prefixIcon != null ? Icon(prefixIcon, size: 20) : null,
        enabled: enabled,
      ),
    );
  }
}
