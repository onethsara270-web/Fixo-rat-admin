import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const FixoApp());
}

class FixoApp extends StatelessWidget {
  const FixoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fixo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppTheme.bg1,
        colorScheme: const ColorScheme.dark(
          primary: AppTheme.accent,
          secondary: AppTheme.accent2,
          surface: AppTheme.bg2,
        ),
        textTheme: TextTheme(
          displayLarge: AppTheme.heading(size: 44, weight: FontWeight.w900),
          headlineMedium: AppTheme.heading(size: 26, weight: FontWeight.w900),
          titleLarge: AppTheme.heading(size: 20, weight: FontWeight.w800),
          bodyLarge: AppTheme.body(size: 14),
          bodyMedium: AppTheme.body(size: 13),
          labelLarge: AppTheme.label(size: 15),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}