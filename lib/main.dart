import 'package:flutter/material.dart';
import 'screens/lista_comidas_screen.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FoodieBook',

      theme: ThemeData(
        useMaterial3: true,

        // =========================
        // COLORES PRINCIPALES
        // =========================
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF7043),
          brightness: Brightness.light,
        ),

        scaffoldBackgroundColor: const Color(0xFFFFF5F2),

        // =========================
        // APP BAR
        // =========================
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          foregroundColor: Colors.black,
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            letterSpacing: 1,
          ),
        ),

        // =========================
        // TARJETAS
        // =========================
        cardTheme: CardThemeData(
          elevation: 5,
          color: Colors.white,
          shadowColor: Color(0x1A000000),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
        ),

        // =========================
        // BOTONES
        // =========================
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF7043),
            foregroundColor: Colors.white,
            elevation: 4,
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),

        // =========================
        // FLOATING BUTTON
        // =========================
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFFF7043),
          foregroundColor: Colors.white,
          elevation: 6,
        ),

        // =========================
        // INPUTS
        // =========================
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: Colors.orange.shade100,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: Color(0xFFFF7043),
              width: 2,
            ),
          ),

          labelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        // =========================
        // TEXTOS
        // =========================
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),

          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),

          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      ),

      // =========================
      // PANTALLA INICIAL
      // =========================
      home: const ListaComidasScreen(),
    );
  }
}