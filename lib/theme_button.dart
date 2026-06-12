import 'package:flutter/material.dart';

class ThemeButton extends StatelessWidget {
  final Function(bool) changeThemeMode;

  const ThemeButton({
    super.key,
    required this.changeThemeMode,
  });

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return IconButton(
      onPressed: () => changeThemeMode(!isLight),
      icon: Icon(
        isLight ? Icons.dark_mode : Icons.light_mode,
      ),
      tooltip: "Toggle Theme",
    );
  }
}
