import 'package:flutter/material.dart';

class MyCustomTheme extends ThemeExtension<MyCustomTheme> {
  // Colores personalizados que no existen en ThemeData estándar
  final Color? successColor;
  final Color? warningColor;

  const MyCustomTheme({
    this.successColor,
    this.warningColor,
  });

  @override
  ThemeExtension<MyCustomTheme> copyWith({
    Color? successColor,
    Color? warningColor,
  }) {
    return MyCustomTheme(
      successColor: successColor ?? this.successColor,
      warningColor: warningColor ?? this.warningColor,
    );
  }

  // 'lerp' es necesario para la transición suave entre temas
  @override
  ThemeExtension<MyCustomTheme> lerp(
      ThemeExtension<MyCustomTheme>? other, double t) {
    if (other is! MyCustomTheme) {
      return this;
    }
    return MyCustomTheme(
      successColor: Color.lerp(successColor, other.successColor, t),
      warningColor: Color.lerp(warningColor, other.warningColor, t),
    );
  }
}


class AppTheme {
  // colores base
  static const _lightPrimaryColor = Colors.blue;
  static const _lightOnPrimaryColor = Colors.white;
  static const _lightBackgroundColor = Color(0xFFF5F5F5);
  static const _lightSurfaceColor = Colors.white;

  static const _darkPrimaryColor = Colors.blueAccent;
  static const _darkOnPrimaryColor = Colors.white;
  static const _darkBackgroundColor = Color(0xFF121212);
  static const _darkSurfaceColor = Color(0xFF1E1E1E);

  // Instancias
  static const _lightCustomTheme = MyCustomTheme(
    successColor: Colors.green,
    warningColor: Colors.orange,
  );

  static const _darkCustomTheme = MyCustomTheme(
    successColor: Colors.greenAccent,
    warningColor: Colors.orangeAccent,
  );

  // --- TEMA CLARO ---
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: _lightPrimaryColor,
    scaffoldBackgroundColor: _lightBackgroundColor,
    cardColor: _lightSurfaceColor,
    colorScheme: const ColorScheme.light(
      primary: _lightPrimaryColor,
      onPrimary: _lightOnPrimaryColor,
      secondary: Colors.amber,
      onSecondary: Colors.black,
      background: _lightBackgroundColor,
      onBackground: Colors.black87,
      surface: _lightSurfaceColor,
      onSurface: Colors.black87,
      error: Colors.red,
      onError: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _lightPrimaryColor,
      foregroundColor: _lightOnPrimaryColor, 
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _lightPrimaryColor,
        foregroundColor: _lightOnPrimaryColor,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),

    extensions: const <ThemeExtension<dynamic>>[
      _lightCustomTheme,
    ],
  );

  // --- TEMA OSCURO ---
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: _darkPrimaryColor,
    scaffoldBackgroundColor: _darkBackgroundColor,
    cardColor: _darkSurfaceColor,
    colorScheme: const ColorScheme.dark(
      primary: _darkPrimaryColor,
      onPrimary: _darkOnPrimaryColor,
      secondary: Colors.amberAccent,
      onSecondary: Colors.black,
      background: _darkBackgroundColor,
      onBackground: Colors.white,
      surface: _darkSurfaceColor,
      onSurface: Colors.white,
      error: Colors.redAccent,
      onError: Colors.black,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkSurfaceColor, 
      foregroundColor: _darkOnPrimaryColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _darkPrimaryColor,
        foregroundColor: _darkOnPrimaryColor,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      labelStyle: TextStyle(color: Colors.white70),
    ),

    extensions: const <ThemeExtension<dynamic>>[
      _darkCustomTheme,
    ],
  );
}
