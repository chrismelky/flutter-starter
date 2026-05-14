import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppPinField extends StatelessWidget {
  final String name;
  final String? label;
  final int length;
  final bool obscure;
  final bool autofocus;
  final List<String? Function(String?)>? validators;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String?>? onCompleted;

  const AppPinField({
    super.key,
    required this.name,
    this.label = 'Verification Code',
    this.length = 6,
    this.obscure = false,
    this.autofocus = true,
    this.validators,
    this.onChanged,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveValidators = validators ??
        [
          FormBuilderValidators.required(),
          FormBuilderValidators.equalLength(length,
              errorText: 'Code must be exactly $length digits'),
          FormBuilderValidators.numeric(
              errorText: 'Code must contain digits only'),
        ];

    return FormBuilderTextField(
      name: name,
      autofocus: autofocus,
      obscureText: obscure,
      keyboardType: TextInputType.number,
      maxLength: length,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 28,
        letterSpacing: 12,
        fontWeight: FontWeight.bold,
      ),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (value) {
        onChanged?.call(value);
        if (value != null && value.length == length) {
          onCompleted?.call(value);
        }
      },
      validator: (value) {
        for (final v in effectiveValidators) {
          final error = v(value);
          if (error != null) return error;
        }
        return null;
      },
      decoration: InputTheme.decoration(
        label: label,
        hint: '0' * length,
        counterText: '',
      ),
    );
  }
}
