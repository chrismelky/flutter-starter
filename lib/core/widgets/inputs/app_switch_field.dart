import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:retail_pos/core/theme/input_theme.dart';

class AppSwitchField extends StatelessWidget {
  final String name;
  final String label;
  final String? subtitle;
  final bool initialValue;
  final bool enabled;
  final ValueChanged<bool?>? onChanged;

  const AppSwitchField({
    super.key,
    required this.name,
    required this.label,
    this.subtitle,
    this.initialValue = false,
    this.enabled = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FormBuilderSwitch(
      name: name,
      initialValue: initialValue,
      enabled: enabled,
      onChanged: onChanged,
      activeColor: InputTheme.focusedBorderColor,
      title: Text(
        label,
        style: const TextStyle(
          fontSize: InputTheme.fontSize,
          color: InputTheme.labelColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: const TextStyle(
                fontSize: InputTheme.errorFontSize,
                color: InputTheme.hintColor,
              ),
            )
          : null,
      decoration: const InputDecoration(border: InputBorder.none),
    );
  }
}
