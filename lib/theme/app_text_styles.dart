/* SEZIONE DEDICATA AGLI STILI DI TESTO DELL'APPLICAZIONE */

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  // Senza colore: il testo prende quello del tema (scuro su chiaro, chiaro su scuro)
  static TextStyle _inter(double size, FontWeight weight, [Color? color]) =>
      GoogleFonts.inter(fontSize: size, fontWeight: weight, color: color);

  // Il grigio "muted" cambia tra tema chiaro e scuro: serve il context
  static Color _muted(BuildContext context) =>
      Theme.of(context).colorScheme.onSurfaceVariant;

  // Titoli della schermata
  static TextStyle get titleScreen => _inter(30, FontWeight.w700);
  static TextStyle get titleHome => _inter(28, FontWeight.w700);
  static TextStyle get titleDetail => _inter(26, FontWeight.w700);
  static TextStyle get section => _inter(18, FontWeight.w600);

  // Card
  static TextStyle get cardTitle => _inter(16, FontWeight.w600);
  static TextStyle cardSubtitle(BuildContext context) =>
      _inter(13, FontWeight.w400, _muted(context));

  // Testi generici
  static TextStyle get body => _inter(16, FontWeight.w400);
  static TextStyle bodyMuted(BuildContext context) =>
      _inter(15, FontWeight.w400, _muted(context));

  // Componenti
  static TextStyle get button => _inter(17, FontWeight.w600, Colors.white);
  static TextStyle get chip => _inter(14, FontWeight.w600);
  static TextStyle get badge => _inter(13, FontWeight.w600, Colors.white);
  static TextStyle get tab => _inter(12, FontWeight.w600);
}