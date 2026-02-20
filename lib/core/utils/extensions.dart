import 'package:flutter/material.dart';

/// Handy [BuildContext] extensions.
extension ContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  MediaQueryData get mq => MediaQuery.of(this);
  double get screenWidth => mq.size.width;
  double get screenHeight => mq.size.height;

  /// Show a quick snackbar.
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colorScheme.error : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

/// String validation helpers.
extension StringX on String {
  bool get isValidEmail =>
      RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);

  bool get isStrongPassword =>
      length >= 8 &&
      contains(RegExp('[A-Z]')) &&
      contains(RegExp('[a-z]')) &&
      contains(RegExp('[0-9]')) &&
      contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
}
