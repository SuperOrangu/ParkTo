/* SEZIONE DEDICATA AI COLORI DELL'APPLICAZIONE */

import 'dart:ui';

// Nomi identici alle variabili del Figma (colore, ecc...)
class AppColors {
  AppColors._();

  static const Color primary     = Color(0xFF1D4ED8);
  static const Color primarySoft = Color(0xFFD3DDF5);
  static const Color ok          = Color(0xFF15803D);
  static const Color okSoft      = Color(0xFFDCFCE7);
  static const Color warn        = Color(0xFFB45309);
  static const Color full        = Color(0xFFB91C1C);
  static const Color gray        = Color(0xFF6B7280);
  static const Color yellow      = Color(0xFFFACC15);

  static const Color bg      = Color(0xFFEFF3F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink     = Color(0xFF0F172A);
  static const Color muted   = Color(0xFF475569);
  static const Color border  = Color(0xFFCBD5E1);

  static const Color map  = Color(0xFFE2E8F0);
  static const Color park = Color(0xFFCDE6D3);

  // Tema scuro
  static const Color primaryDark     = Color(0xFF60A5FA); // blu più chiaro, leggibile sul nero
  static const Color primarySoftDark = Color(0xFF1E3A8A);
  static const Color bgDark          = Color(0xFF0B1220);
  static const Color surfaceDark     = Color(0xFF131C2E);
  static const Color inkDark         = Color(0xFFE2E8F0);
  static const Color mutedDark       = Color(0xFF94A3B8);
  static const Color borderDark      = Color(0xFF2A3A55);
}