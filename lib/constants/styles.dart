import 'package:flutter/material.dart';

/// Creates a markdown base [TextStyle] that derives its color from the current
/// theme so it works in both dark and light modes.
TextStyle markdownBaseStyle(BuildContext context) {
  return TextStyle(
    color: Theme.of(context).colorScheme.onSurface,
    fontFamily: 'Arial',
    fontFamilyFallback: const ['Apple Color Emoji', 'Noto Color Emoji'],
  );
}
