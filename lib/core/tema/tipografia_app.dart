import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colores_app.dart';

class TipografiaApp {
  static TextTheme get textTheme {
    return GoogleFonts.manropeTextTheme().copyWith(
      displayLarge: GoogleFonts.manrope(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: ColoresApp.textoPrimario,
      ),
      titleLarge: GoogleFonts.manrope(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: ColoresApp.textoPrimario,
      ),
      bodyLarge: GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: ColoresApp.textoPrimario,
      ),
      bodyMedium: GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: ColoresApp.textoSecundario,
      ),
    );
  }

  // Prevenir instanciación
  TipografiaApp._();
}
