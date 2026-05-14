import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppBarcodeField extends StatelessWidget {
  final String name;
  final String? label;
  final List<String? Function(String?)>? validators;
  final bool enabled;
  final ValueChanged<String?>? onChanged;
  final VoidCallback? onScan;

  const AppBarcodeField({
    super.key,
    required this.name,
    this.label = 'Barcode / SKU',
    this.validators,
    this.enabled = true,
    this.onChanged,
    this.onScan,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: name,
      enabled: enabled,
      keyboardType: TextInputType.text,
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
        hint: 'Scan or type barcode',
        prefixIcon: const Icon(Icons.qr_code_outlined, size: 20),
        enabled: enabled,
        suffixIcon: IconButton(
          icon: const Icon(Icons.camera_alt_outlined, size: 20),
          color: InputTheme.labelColor,
          tooltip: 'Scan barcode',
          onPressed: enabled ? onScan : null,
        ),
        counterText: '',
      ),
    );
  }
}
