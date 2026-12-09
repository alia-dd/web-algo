import 'package:flutter/material.dart';
import 'package:flutter_syntax_view/flutter_syntax_view.dart';

class SyntaxThemeExtension extends ThemeExtension<SyntaxThemeExtension> {
  final SyntaxTheme syntaxTheme;

  const SyntaxThemeExtension({required this.syntaxTheme});

  @override
  SyntaxThemeExtension copyWith({SyntaxTheme? syntaxTheme}) {
    return SyntaxThemeExtension(
      syntaxTheme: syntaxTheme ?? this.syntaxTheme,
    );
  }

  @override
  SyntaxThemeExtension lerp(ThemeExtension<SyntaxThemeExtension>? other, double t) {
    if (other is! SyntaxThemeExtension) return this;
    return SyntaxThemeExtension(
      syntaxTheme: t < 0.5 ? syntaxTheme : other.syntaxTheme,
    );
  }
}

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
      surface: Colors.grey.shade100,
      // primary: Colors.pink,
      primary: Color(0xFF0F5257),
      // secondary: Colors.pink.shade300,
      secondary: Color(0xFFA4D4B4),
      onPrimary : Colors.grey.shade900,
      onTertiary: Colors.grey.shade900


  ),
  extensions: [
    SyntaxThemeExtension(syntaxTheme: SyntaxTheme.vscodeLight()), // 👈 Light syntax
  ],
);
ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
      surface: Colors.grey.shade900,
      // primary: Colors.pink,
    primary: Color(0xFF0F5257),
      secondary: Colors.grey[700]!,
      onPrimary : Colors.grey.shade50,
      // onTertiary: Colors.pink
    onTertiary: Color(0xFF0F5257),


  ),
  extensions:  [
    SyntaxThemeExtension(syntaxTheme: SyntaxTheme.vscodeDark()), // 👈 Dark syntax
  ],
);