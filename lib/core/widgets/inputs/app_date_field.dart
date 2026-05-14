import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppDateField extends StatelessWidget {
  final String name;
  final String? label;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateTime? initialValue;
  final List<String? Function(DateTime?)>? validators;
  final bool enabled;
  final ValueChanged<DateTime?>? onChanged;

  const AppDateField({
    super.key,
    required this.name,
    this.label,
    this.firstDate,
    this.lastDate,
    this.initialValue,
    this.validators,
    this.enabled = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderDateTimePicker(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      inputType: InputType.date,
      format: DateFormat('dd/MM/yyyy'),
      firstDate: firstDate ?? DateTime(2020),
      lastDate: lastDate ?? DateTime.now().add(const Duration(days: 365)),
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
        hint: 'dd/mm/yyyy',
        prefixIcon:
            const Icon(Icons.calendar_today_outlined, size: 20),
        enabled: enabled,
      ),
    );
  }
}
