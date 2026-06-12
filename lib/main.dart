import 'package:flutter/material.dart';
import 'home_page.dart';
import 'constants.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  ThemeMode themeMode = ThemeMode.light;
  ColorSelection selectedColor = ColorSelection.deepPurple;

  void changeThemeMode(bool isLight) {
    setState(() {
      themeMode = isLight ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void changeColor(int index) {
    setState(() {
      selectedColor = ColorSelection.values[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: selectedColor.color,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: selectedColor.color,
        brightness: Brightness.dark,
      ),
      home: HomePage(
        changeThemeMode: changeThemeMode,
        changeColor: changeColor,
        selectedColor: selectedColor,
      ),
    );
  }
}
