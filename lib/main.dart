import 'package:flutter/material.dart';
import 'features/home/home_page.dart';
import 'core/theme/app_theme.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          title: 'Flutter Theme App',
          debugShowCheckedModeBanner: false,
          
         
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          
          
          themeMode: currentMode,
          
          home: const HomePage(),
        );
      },
    );
  }
}
