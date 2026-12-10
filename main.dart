import 'package:flutter/material.dart';
import 'screens/pantalla_bienvenida.dart';

void main() => runApp(const CercaApp());

/// Widget raíz de la app Cerca.
/// Centraliza paleta y tipografía (ThemeData) replicando el prototipo de Figma.
class CercaApp extends StatelessWidget {
  const CercaApp({super.key});

  // Colores aproximados de las capturas: ajústalos con los HEX exactos de Figma.
  static const Color verdeOscuro = Color(0xFF1B5E4B); // botón principal, titulares
  static const Color verdeMenta = Color(0xFFCFEBDD); // chips, botón secundario
  static const Color fondo = Color(0xFFF6F7F1); // fondo de pantalla
  static const Color textoSecundario = Color(0xFF5F6B66);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cerca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: verdeOscuro,
          primary: verdeOscuro,
          secondary: verdeMenta,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: fondo,
        // TODO: declara la fuente de Figma en pubspec.yaml (parece una sans
        // geométrica tipo Figtree/Plus Jakarta Sans) y cambia el nombre aquí.
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
              fontSize: 32, fontWeight: FontWeight.w700, color: verdeOscuro, height: 1.2),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 14, color: textoSecundario),
          bodySmall: TextStyle(fontSize: 12, color: textoSecundario),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE2E6E1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE2E6E1)),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE2E6E1)),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: verdeOscuro,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ),
      home: const PantallaBienvenida(),
    );
  }
}
