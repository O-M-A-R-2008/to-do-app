import 'package:flutter/material.dart';

ThemeData lighmode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    background: Color(0xFFFFF1F3),
    primary: Color(0xFFD3F5F2),
    secondary: Color(0xFF333333)

  )
);

ThemeData darkmoode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    background: Color(0xFF1B263B),
    primary: Color(0xFF2E3C50),
secondary: Color(0xFFECEFF1)
  )
);