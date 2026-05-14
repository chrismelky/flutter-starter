import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppChoiceChipsField<T> extends StatelessWidget {
  final String name;
  final String? label;
  final List<FormBuilderChipOption<T>> options;
  final List<String? Function(T?)>? validators;
  final bool enabled;
  final T? initialValue;
  final ValueChanged<T?>? onChanged;
  final WrapAlignment alignment;

  const AppChoiceChipsField({
    super.key,
    required this.name,
    required this.options,
    this.label,
    this.validators,
    this.enabled = true,
    this.initialValue,
    this.onChanged,
    this.alignment = WrapAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FormBuilderChoiceChips<T>(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      options: options,
      onChanged: onChanged,
      alignment: alignment,
      selectedColor: InputTheme.focusedBorderColor,
      backgroundColor: InputTheme.fillColor,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(InputTheme.borderRadius),
        side: const BorderSide(color: InputTheme.borderColor),
      ),
      selectedShadowColor: Colors.transparent,
      shadowColor: Colors.transparent,
      labelStyle: TextStyle(
        fontSize: InputTheme.fontSize,
        color: colorScheme.onSurface,
      ),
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
        enabled: enabled,
      ).copyWith(
        // Chips don't need the standard border box
        filled: false,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
