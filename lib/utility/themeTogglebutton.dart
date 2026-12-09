import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:algorithm_visualizer/theme/theme.dart'; // your lightMode & darkMode
import 'package:algorithm_visualizer/theme/theme_provider.dart'; // your provider

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isLight = themeProvider.themeData == lightMode;

    return IconButton(
      icon: Icon(
        isLight ? Icons.wb_sunny : Icons.nightlight_round,
        color: Provider.of<ThemeProvider>(context).themeData == lightMode
            ? darkMode.colorScheme.surface
            : lightMode.colorScheme.surface,
      ),
      onPressed: () {
        themeProvider.toggleTheme();
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent
    );
  }
}
