import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Themeprovider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _accentColor = "Blue";

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  String get accentColor => _accentColor;

  MaterialColor get selectedSwatch {
    switch (_accentColor) {
      case "Red":
        return Colors.red;
      case "Green":
        return Colors.green;
      case "Blue":
        return Colors.blue;
      default:
        return Colors.pink;
    }
  }

  void toggleTheme() {
    _themeMode =
    _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setAccentColor(String color) {
    _accentColor = color;
    notifyListeners();
  }
}
