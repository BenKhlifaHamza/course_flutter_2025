import 'package:flutter/material.dart';

ThemeData myThemeData() {
  AppBarTheme myAppBarTheme = AppBarTheme(backgroundColor: Colors.redAccent);
  return ThemeData(
    appBarTheme: myAppBarTheme,
    fontFamily: 'Lora',
    textTheme: TextTheme(
      bodySmall: TextStyle(
        color: Colors.red,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: Colors.pink,
        fontSize: 30,
        fontWeight: FontWeight.bold,
        fontFamily: "RobotoSlab",
      ),
    ),
  );
}
