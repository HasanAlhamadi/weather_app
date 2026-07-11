import 'package:flutter/material.dart';

class AppDialog {
  /// Show a themed dialog with configurable title, message, and action buttons.
  ///
  /// [context] — BuildContext for the dialog.
  /// [title] — Dialog title (displayed in primary color).
  /// [message] — Dialog body text.
  /// [actions] — Optional list of action widgets. Defaults to a single "OK"
  ///   button that pops the dialog.
  static Future<void> show({
    required BuildContext context,
    required String title,
    required String message,
    List<Widget>? actions,
  }) {
    final colors = Theme.of(context).colorScheme;

    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color.fromARGB(230, 50, 50, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors.primary.withAlpha(100)),
        ),
        title: Text(
          title,
          style: TextStyle(color: colors.primary, fontWeight: FontWeight.bold),
        ),
        content: Text(message, style: TextStyle(color: colors.surface)),
        actions:
            actions ??
            [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('OK', style: TextStyle(color: colors.secondary)),
              ),
            ],
      ),
    );
  }
}
