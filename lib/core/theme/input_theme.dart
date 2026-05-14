import 'package:flutter/material.dart';

class InputTheme {
  InputTheme._();

  // Border
  static const double borderRadius = 12.0;
  static const double borderWidth = 1.0;
  static const double focusedBorderWidth = 1.5;

  // Colors
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color focusedBorderColor = Color(0xFF4CAF50);
  static const Color errorBorderColor = Color(0xFFE53935);
  static const Color fillColor = Color(0xFFF9F9F9);
  static const Color disabledFillColor = Color(0xFFF0F0F0);
  static const Color labelColor = Color(0xFF616161);
  static const Color hintColor = Color(0xFFBDBDBD);
  static const Color errorColor = Color(0xFFE53935);

  // Spacing
  static const EdgeInsets contentPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 14);
  static const double fieldSpacing = 16.0;

  // Text
  static const double fontSize = 15.0;
  static const double labelFontSize = 13.0;
  static const double errorFontSize = 12.0;

  static InputDecoration decoration({
    String? label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? prefix,
    bool enabled = true,
    String? counterText,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      prefixText: prefix,
      counterText: counterText,
      filled: true,
      fillColor: enabled ? fillColor : disabledFillColor,
      contentPadding: contentPadding,
      labelStyle:
          const TextStyle(fontSize: labelFontSize, color: labelColor),
      hintStyle: const TextStyle(fontSize: fontSize, color: hintColor),
      errorStyle:
          const TextStyle(fontSize: errorFontSize, color: errorColor),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide:
            const BorderSide(color: borderColor, width: borderWidth),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide:
            const BorderSide(color: borderColor, width: borderWidth),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(
            color: focusedBorderColor, width: focusedBorderWidth),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide:
            const BorderSide(color: errorBorderColor, width: borderWidth),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(
            color: errorBorderColor, width: focusedBorderWidth),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(
            color: borderColor.withAlpha(128), width: borderWidth),
      ),
    );
  }
}
