import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const NutriTrackApp());
}

class NutriTrackApp extends StatelessWidget {
  const NutriTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF0B0F14);
    const surface = Color(0xFF121821);
    const primary = Color(0xFF66E3A1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NutriTrack',
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          surface: surface,
          primary: primary,
          secondary: Color(0xFF7DD3FC),
          onPrimary: Colors.black,
          onSecondary: Colors.black,
        ),
        cardTheme: const CardThemeData(
          color: surface,
          elevation: 0,
        ).copyWith(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF17202A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            borderSide: BorderSide(color: primary, width: 1.2),
          ),
          labelStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.75),
          ),
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.45),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}