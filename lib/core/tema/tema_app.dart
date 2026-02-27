import 'package:flutter/material.dart';
import 'colores_app.dart';
import 'tipografia_app.dart';

class TemaApp {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ColoresApp.primario,
        primary: ColoresApp.primario,
        secondary: ColoresApp.exito,
        tertiary: ColoresApp.advertencia,
        surface: ColoresApp.superficie,
        background: ColoresApp.fondo,
      ),
      scaffoldBackgroundColor: ColoresApp.fondo,
      textTheme: TipografiaApp.textTheme,
      cardTheme: CardThemeData(
        color: ColoresApp.superficie,
        elevation: 0, // Las sombras se manejan sutilmente
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24), // Sistema de Diseño: 20-24px
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: ColoresApp.fondo,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: ColoresApp.textoPrimario),
        titleTextStyle: TipografiaApp.textTheme.titleLarge,
      ),
    );
  }

  // Prevenir instanciación
  TemaApp._();
}
