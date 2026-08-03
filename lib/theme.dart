
import 'package:flutter/material.dart';
 
class AppTheme {
 
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
 
    scaffoldBackgroundColor: Colors.black,
 
    colorScheme: const ColorScheme.dark(
      primary: Colors.greenAccent,
      secondary: Colors.greenAccent,
      surface: Colors.black,
    ),
 
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
 
    cardColor: Colors.grey.shade900,
    dividerColor: Colors.white24,
 
    iconTheme: const IconThemeData(
      color: Colors.white,
    ),
 
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Colors.greenAccent,
      unselectedItemColor: Colors.black,
      type: BottomNavigationBarType.fixed,
    ),
 
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.greenAccent
            : Colors.grey,
      ),
    ),
 
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.grey.shade900,
    ),
 
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        color: Colors.white70,
      ),
      titleLarge: TextStyle(
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        color: Colors.white,
      ),
    ),
  );
 
  static ThemeData lightTheme = ThemeData(
 
    brightness: Brightness.light,
 
    scaffoldBackgroundColor: Colors.grey.shade100,
 
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF00C853),
      secondary: Color(0xFF00C853),
      surface: Colors.white,
    ),
 
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
    ),
 
    cardColor: Colors.white,
    dividerColor: Colors.black12,
 
    iconTheme: const IconThemeData(
      color: Colors.black87,
    ),
 
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.black,
      selectedItemColor: Color(0xFF00C853),
      unselectedItemColor: Colors.white,
      type: BottomNavigationBarType.fixed,
    ),
 
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? const Color(0xFF00C853)
            : Colors.grey,
      ),
    ),
 
    dialogTheme: const DialogThemeData(
      backgroundColor: Colors.white,
    ),
 
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        color: Colors.black,
      ),
      bodyMedium: TextStyle(
        color: Colors.black87,
      ),
      titleLarge: TextStyle(
        color: Colors.black,
      ),
      titleMedium: TextStyle(
        color: Colors.black,
      ),
    ),
  );
}
 