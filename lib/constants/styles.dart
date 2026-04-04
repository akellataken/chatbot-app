import 'package:flutter/material.dart';

/// Creates a markdown base [TextStyle] that derives its color from the current
/// theme so it works in both dark and light modes.
TextStyle markdownBaseStyle(BuildContext context) {
  final theme = Theme.of(context);
  final baseStyle = theme.textTheme.bodyLarge ?? const TextStyle();

  return baseStyle.copyWith(
    color: Theme.of(context).colorScheme.onSurface,
    fontFamilyFallback: const ['Apple Color Emoji', 'Noto Color Emoji'],
  );
}

TextStyle accessibilityAwareTextStyle(BuildContext context, TextStyle style) {
  if (!MediaQuery.boldTextOf(context)) {
    return style;
  }

  return style.copyWith(
    fontWeight: _bolderFontWeight(style.fontWeight ?? FontWeight.w400),
  );
}

FontWeight _bolderFontWeight(FontWeight fontWeight) {
  switch (fontWeight) {
    case FontWeight.w100:
      return FontWeight.w200;
    case FontWeight.w200:
      return FontWeight.w300;
    case FontWeight.w300:
      return FontWeight.w400;
    case FontWeight.w400:
      return FontWeight.w600;
    case FontWeight.w500:
      return FontWeight.w700;
    case FontWeight.w600:
      return FontWeight.w800;
    case FontWeight.w700:
      return FontWeight.w900;
    case FontWeight.w800:
    case FontWeight.w900:
      return FontWeight.w900;
  }

  return FontWeight.w900;
}
