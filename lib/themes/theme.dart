import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.light(
    surface: Color.fromARGB(255, 75, 146, 255), ////////////// clipper
    primary: Colors.black, //////// text
    secondary: Colors.grey.shade300, ////// toggle
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color.fromARGB(255, 75, 146, 255),
  ),
  buttonTheme: ButtonThemeData(
    colorScheme: ColorScheme.light(
      surface: Colors.white,
      primary: Colors.grey.shade900,
    ),
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.grey.shade400,
  colorScheme: ColorScheme.dark(
    surface: Colors.grey.shade900, //////// clipper
    primary: Colors.white, /////////// text
    secondary: Colors.grey.shade900, /////////// toggle and text
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey.shade900,
  ),
  buttonTheme: ButtonThemeData(
    colorScheme: ColorScheme.dark(
      surface: Colors.grey.shade900,
      primary: Colors.grey.shade200,
    ),
  ),
);
