import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppPasswordField extends StatefulWidget {
  final String name;
  final String? label;
  final List<String? Function(String?)>? validators;
  final bool enabled;

  const AppPasswordField({
    super.key,
    required this.name,
    this.label = 'Password',
    this.validators,
    this.enabled = true,
  });

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final effectiveValidators = widget.validators ??
        [
          FormBuilderValidators.required(),
          FormBuilderValidators.minLength(6,
              errorText: 'Password must be at least 6 characters'),
        ];

    return FormBuilderTextField(
      name: widget.name,
      enabled: widget.enabled,
      obscureText: _obscure,
      keyboardType: TextInputType.visiblePassword,
      validator: (value) {
        for (final v in effectiveValidators) {
          final error = v(value);
          if (error != null) return error;
        }
        return null;
      },
      decoration: InputTheme.decoration(
        label: widget.label,
        prefixIcon: const Icon(Icons.lock_outlined, size: 20),
        enabled: widget.enabled,
        suffixIcon: IconButton(
          icon: Icon(
            _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            size: 20,
            color: InputTheme.labelColor,
          ),
          onPressed: () => setState(() => _obscure = !_obscure),
        ),
      ),
    );
  }
}
