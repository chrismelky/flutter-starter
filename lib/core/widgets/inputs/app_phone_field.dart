import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppPhoneField extends StatelessWidget {
  final String name;
  final String? label;
  final String countryCode;
  final List<String? Function(String?)>? validators;
  final bool enabled;
  final ValueChanged<String?>? onChanged;
  final String? initialValue;

  const AppPhoneField({
    super.key,
    required this.name,
    this.label = 'Phone Number',
    this.countryCode = '+255',
    this.validators,
    this.enabled = true,
    this.onChanged,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveValidators = validators ??
        [
          FormBuilderValidators.required(),
          FormBuilderValidators.numeric(
              errorText: 'Enter digits only after country code'),
          FormBuilderValidators.minLength(9,
              errorText: 'Phone number too short'),
          FormBuilderValidators.maxLength(10,
              errorText: 'Phone number too long'),
        ];

    return FormBuilderTextField(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      keyboardType: TextInputType.phone,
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
        hint: 'XXXXXXXXX',
        prefixIcon:
            const Icon(Icons.phone_outlined, size: 20),
        prefix: '$countryCode ',
        enabled: enabled,
        counterText: '',
      ),
    );
  }
}
