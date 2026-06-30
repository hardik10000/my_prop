import 'package:flutter/material.dart';
import 'package:property_selling/screen/auth/Splash_screen.dart';
import 'package:property_selling/utils/theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeManager.themeModeNotifier,
      builder: (context, themeMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'property app',
          themeMode: themeMode,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0F2F64),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: Colors.grey[50],
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              elevation: 0,
              iconTheme: IconThemeData(color: Color(0xFF0F2F64)),
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0F2F64),
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF121214),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF121214),
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.white),
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}

