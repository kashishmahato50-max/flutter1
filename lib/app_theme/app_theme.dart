import 'package:flutter/material.dart';

class AppTheme {
  static final themeData = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: Colors.brown),
    textTheme: TextTheme(
      displaySmall: TextStyle(
        fontSize: 14,
        color: Colors.amberAccent,
        fontWeight: FontWeight.w400,
        fontFamily: 'ComingSoon-Regular',
      ),
      displayMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      displayLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    ),
  );
}
