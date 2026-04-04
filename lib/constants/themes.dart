import 'package:flutter/material.dart';

// ───────────────────────────────────────────────────────────────────────────────
// Chat Theme Extension — chat-specific colours not covered by Material ColorScheme
// ───────────────────────────────────────────────────────────────────────────────

@immutable
class ChatThemeExtension extends ThemeExtension<ChatThemeExtension> {
  const ChatThemeExtension({
    required this.userBubbleColor,
    required this.userBubbleTextColor,
    required this.markdownCodeBackground,
    required this.markdownCodeBorderColor,
    required this.markdownCodeTextColor,
    required this.markdownBlockquoteBackground,
    required this.markdownBlockquoteAccent,
    required this.scrollToBottomButtonColor,
    required this.inputAreaBackground,
    required this.inputFieldFillColor,
    required this.drawerSurfaceColor,
  });

  final Color userBubbleColor;
  final Color userBubbleTextColor;
  final Color markdownCodeBackground;
  final Color markdownCodeBorderColor;
  final Color markdownCodeTextColor;
  final Color markdownBlockquoteBackground;
  final Color markdownBlockquoteAccent;
  final Color scrollToBottomButtonColor;
  final Color inputAreaBackground;
  final Color inputFieldFillColor;
  final Color drawerSurfaceColor;

  @override
  ChatThemeExtension copyWith({
    Color? userBubbleColor,
    Color? userBubbleTextColor,
    Color? markdownCodeBackground,
    Color? markdownCodeBorderColor,
    Color? markdownCodeTextColor,
    Color? markdownBlockquoteBackground,
    Color? markdownBlockquoteAccent,
    Color? scrollToBottomButtonColor,
    Color? inputAreaBackground,
    Color? inputFieldFillColor,
    Color? drawerSurfaceColor,
  }) {
    return ChatThemeExtension(
      userBubbleColor: userBubbleColor ?? this.userBubbleColor,
      userBubbleTextColor: userBubbleTextColor ?? this.userBubbleTextColor,
      markdownCodeBackground:
          markdownCodeBackground ?? this.markdownCodeBackground,
      markdownCodeBorderColor:
          markdownCodeBorderColor ?? this.markdownCodeBorderColor,
      markdownCodeTextColor:
          markdownCodeTextColor ?? this.markdownCodeTextColor,
      markdownBlockquoteBackground:
          markdownBlockquoteBackground ?? this.markdownBlockquoteBackground,
      markdownBlockquoteAccent:
          markdownBlockquoteAccent ?? this.markdownBlockquoteAccent,
      scrollToBottomButtonColor:
          scrollToBottomButtonColor ?? this.scrollToBottomButtonColor,
      inputAreaBackground: inputAreaBackground ?? this.inputAreaBackground,
      inputFieldFillColor: inputFieldFillColor ?? this.inputFieldFillColor,
      drawerSurfaceColor: drawerSurfaceColor ?? this.drawerSurfaceColor,
    );
  }

  @override
  ChatThemeExtension lerp(covariant ChatThemeExtension? other, double t) {
    if (other == null) return this;
    return ChatThemeExtension(
      userBubbleColor: Color.lerp(userBubbleColor, other.userBubbleColor, t)!,
      userBubbleTextColor: Color.lerp(
        userBubbleTextColor,
        other.userBubbleTextColor,
        t,
      )!,
      markdownCodeBackground: Color.lerp(
        markdownCodeBackground,
        other.markdownCodeBackground,
        t,
      )!,
      markdownCodeBorderColor: Color.lerp(
        markdownCodeBorderColor,
        other.markdownCodeBorderColor,
        t,
      )!,
      markdownCodeTextColor: Color.lerp(
        markdownCodeTextColor,
        other.markdownCodeTextColor,
        t,
      )!,
      markdownBlockquoteBackground: Color.lerp(
        markdownBlockquoteBackground,
        other.markdownBlockquoteBackground,
        t,
      )!,
      markdownBlockquoteAccent: Color.lerp(
        markdownBlockquoteAccent,
        other.markdownBlockquoteAccent,
        t,
      )!,
      scrollToBottomButtonColor: Color.lerp(
        scrollToBottomButtonColor,
        other.scrollToBottomButtonColor,
        t,
      )!,
      inputAreaBackground: Color.lerp(
        inputAreaBackground,
        other.inputAreaBackground,
        t,
      )!,
      inputFieldFillColor: Color.lerp(
        inputFieldFillColor,
        other.inputFieldFillColor,
        t,
      )!,
      drawerSurfaceColor: Color.lerp(
        drawerSurfaceColor,
        other.drawerSurfaceColor,
        t,
      )!,
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────────
// Dark Theme
// ───────────────────────────────────────────────────────────────────────────────

const _darkColorScheme = ColorScheme.dark(
  surface: Color(0xFF0D0D0D),
  onSurface: Colors.white,
  onSurfaceVariant: Color(0xFF9E9E9E),
  primary: Color(0xFFBB86FC),
  onPrimary: Colors.black,
  primaryContainer: Color(0xFF3700B3),
  secondary: Color(0xFF7B1FA2),
  onSecondary: Colors.white,
  surfaceContainerHighest: Color(0xFF1E1E1E),
  error: Color(0xFFCF6679),
  outline: Color(0xFF333333),
  outlineVariant: Color(0xFF4D3366),
  inverseSurface: Color(0xFFE0E0E0),
);

final darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: _darkColorScheme,
  scaffoldBackgroundColor: _darkColorScheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: _darkColorScheme.surface,
    foregroundColor: _darkColorScheme.onSurface,
    elevation: 0,
  ),
  iconTheme: IconThemeData(color: _darkColorScheme.onSurface),
  dividerTheme: const DividerThemeData(color: Colors.white10),
  textTheme: const TextTheme(
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    titleMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: Colors.white),
    bodyMedium: TextStyle(fontSize: 14, color: Colors.white),
    bodySmall: TextStyle(fontSize: 10, color: Color(0xFF9E9E9E)),
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    labelMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    labelSmall: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF1E1E1E),
    hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: Color(0xFF4D3366), width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: Color(0xFFBB86FC), width: 2),
    ),
  ),
  extensions: const [
    ChatThemeExtension(
      userBubbleColor: Color(0xCCBB86FC),
      userBubbleTextColor: Colors.white,
      markdownCodeBackground: Color(0xFF1E1E1E),
      markdownCodeBorderColor: Colors.white24,
      markdownCodeTextColor: Colors.amberAccent,
      markdownBlockquoteBackground: Color(0x0DFFFFFF),
      markdownBlockquoteAccent: Color(0xFFBB86FC),
      scrollToBottomButtonColor: Color(0xCCBB86FC),
      inputAreaBackground: Color(0xFF121212),
      inputFieldFillColor: Color(0xFF1E1E1E),
      drawerSurfaceColor: Color(0xCC303030),
    ),
  ],
);

// ───────────────────────────────────────────────────────────────────────────────
// Light Theme
// ───────────────────────────────────────────────────────────────────────────────

const _lightColorScheme = ColorScheme.light(
  surface: Colors.white,
  onSurface: Color(0xFF1C1B1F),
  onSurfaceVariant: Color(0xFF757575),
  primary: Color(0xFF6200EE),
  onPrimary: Colors.white,
  primaryContainer: Color(0xFFEDE0FF),
  secondary: Color(0xFF9C27B0),
  onSecondary: Colors.white,
  surfaceContainerHighest: Color(0xFFF3E5F5),
  error: Color(0xFFB00020),
  outline: Color(0xFFE0E0E0),
  outlineVariant: Color(0xFFD1C4E9),
  inverseSurface: Color(0xFF303030),
);

final lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: _lightColorScheme,
  scaffoldBackgroundColor: _lightColorScheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: _lightColorScheme.surface,
    foregroundColor: _lightColorScheme.onSurface,
    elevation: 0,
  ),
  iconTheme: IconThemeData(color: _lightColorScheme.onSurface),
  dividerTheme: DividerThemeData(color: Colors.grey.shade300),
  textTheme: const TextTheme(
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1C1B1F),
    ),
    titleMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1C1B1F),
    ),
    bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF1C1B1F)),
    bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF1C1B1F)),
    bodySmall: TextStyle(fontSize: 10, color: Color(0xFF757575)),
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF1C1B1F),
    ),
    labelMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Color(0xFF1C1B1F),
    ),
    labelSmall: TextStyle(fontSize: 12, color: Color(0xFF757575)),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFF5F5F5),
    hintStyle: const TextStyle(color: Color(0xFF757575)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: Color(0xFFD1C4E9), width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: Color(0xFF6200EE), width: 2),
    ),
  ),
  extensions: const [
    ChatThemeExtension(
      userBubbleColor: Color(0xFF6200EE),
      userBubbleTextColor: Colors.white,
      markdownCodeBackground: Color(0xFFF5F5F5),
      markdownCodeBorderColor: Color(0xFFE0E0E0),
      markdownCodeTextColor: Color(0xFFD84315),
      markdownBlockquoteBackground: Color(0xFFF3E5F5),
      markdownBlockquoteAccent: Color(0xFF6200EE),
      scrollToBottomButtonColor: Color(0xFF6200EE),
      inputAreaBackground: Color(0xFFFAFAFA),
      inputFieldFillColor: Color(0xFFF5F5F5),
      drawerSurfaceColor: Color(0xF5FAFAFA),
    ),
  ],
);
