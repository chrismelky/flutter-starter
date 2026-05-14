import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppCurrencyField extends StatelessWidget {
  final String name;
  final String? label;
  final String currency;
  final List<String? Function(String?)>? validators;
  final bool enabled;
  final String? initialValue;
  final ValueChanged<String?>? onChanged;

  const AppCurrencyField({
    super.key,
    required this.name,
    this.label,
    this.currency = 'TZS',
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
        ];

    return FormBuilderTextField(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      keyboardType:
          const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ],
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
        prefixIcon: const Icon(Icons.payments_outlined, size: 20),
        prefix: '$currency ',
        enabled: enabled,
        counterText: '',
      ),
    );
  }
}
