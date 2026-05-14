import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppNumberField extends StatelessWidget {
  final String name;
  final String? label;
  final IconData? prefixIcon;
  final num? min;
  final num? max;
  final bool allowDecimal;
  final List<String? Function(String?)>? validators;
  final bool enabled;
  final String? initialValue;
  final ValueChanged<String?>? onChanged;

  const AppNumberField({
    super.key,
    required this.name,
    this.label,
    this.prefixIcon,
    this.min,
    this.max,
    this.allowDecimal = false,
    this.validators,
    this.enabled = true,
    this.initialValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveValidators = validators ??
        [
          FormBuilderValidators.required(),
          FormBuilderValidators.numeric(),
          if (min != null) FormBuilderValidators.min(min!),
          if (max != null) FormBuilderValidators.max(max!),
        ];

    final formatter = allowDecimal
        ? FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
        : FilteringTextInputFormatter.digitsOnly;

    return FormBuilderTextField(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      keyboardType: allowDecimal
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.number,
      inputFormatters: [formatter],
      onChanged: onChanged,
      validator: (value) {
        for (final v in effectiveValidators) {
          final error = v(value);
          if (error != null) return error;
        }
        return null;
      },
      decoration: InputTheme.decoration(
        label: label,
        prefixIcon:
            prefixIcon != null ? Icon(prefixIcon, size: 20) : null,
        enabled: enabled,
        counterText: '',
      ),
    );
  }
}
