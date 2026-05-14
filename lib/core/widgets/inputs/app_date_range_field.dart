import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppDateRangeField extends StatelessWidget {
  final String name;
  final String? label;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateTimeRange? initialValue;
  final List<String? Function(DateTimeRange?)>? validators;
  final bool enabled;

  const AppDateRangeField({
    super.key,
    required this.name,
    this.label = 'Date Range',
    this.firstDate,
    this.lastDate,
    this.initialValue,
    this.validators,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd/MM/yyyy');

    return FormBuilderDateRangePicker(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      firstDate: firstDate ?? DateTime(2020),
      lastDate: lastDate ?? DateTime.now().add(const Duration(days: 365)),
      format: fmt,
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
        hint: 'dd/mm/yyyy — dd/mm/yyyy',
        prefixIcon:
            const Icon(Icons.date_range_outlined, size: 20),
        enabled: enabled,
      ),
    );
  }
}
