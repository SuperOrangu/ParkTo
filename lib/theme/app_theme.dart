/* SEZIONE DEDICATA AL TEMA DELL'APPLICAZIONE */

import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  // Raggi presi dal Figma
  static const double radiusCard = 16;
  static const double radiusButton = 14;
  static const double radiusPill = 999;

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  // Un'unica funzione costruisce i due temi: cambiano solo i colori
  static ThemeData _build(Brightness brightness) {
    final scuro = brightness == Brightness.dark;

    final primary = scuro ? AppColors.primaryDark : AppColors.primary;
    final primarySoft =
        scuro ? AppColors.primarySoftDark : AppColors.primarySoft;
    final bg = scuro ? AppColors.bgDark : AppColors.bg;
    final surface = scuro ? AppColors.surfaceDark : AppColors.surface;
    final ink = scuro ? AppColors.inkDark : AppColors.ink;
    final muted = scuro ? AppColors.mutedDark : AppColors.muted;
    final border = scuro ? AppColors.borderDark : AppColors.border;

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    ).copyWith(
      primary: primary,
      onPrimary: scuro ? AppColors.bgDark : Colors.white,
      primaryContainer: primarySoft,
      surface: surface,
      onSurface: ink,
      onSurfaceVariant: muted,
      outline: border,
      error: AppColors.full,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,

      // Colore base di tutti i testi
      textTheme: ThemeData(brightness: brightness)
          .textTheme
          .apply(bodyColor: ink, displayColor: ink),

      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: ink,
        elevation: 0,
      ),

      dividerTheme: DividerThemeData(color: border),

      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: BorderSide(color: border),
        ),
      ),

      // Sezione "Portami lì": blu pieno con testo bianco in entrambi i temi
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          textStyle: AppTextStyles.button,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),

      // Sezione "Aggiungi ai preferiti"
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size.fromHeight(52),
          textStyle: AppTextStyles.button.copyWith(color: primary),
          side: BorderSide(color: primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),

      // Filtri "Tutti / Blu / Gialli"
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: AppColors.primary,
        side: BorderSide(color: border),
        labelStyle: AppTextStyles.chip,
        shape: const StadiumBorder(),
        showCheckmark: false,
      ),

      // Barra di ricerca "Cerca un indirizzo"
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: AppTextStyles.body.copyWith(fontSize: 15, color: muted),
        prefixIconColor: muted,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),
      ),

      // Tab bar: "Home / Mappa / Lista / Preferiti"
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: primarySoft,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyles.tab.copyWith(color: selected ? primary : muted);
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? primary : muted);
        }),
      ),
    );
  }
}