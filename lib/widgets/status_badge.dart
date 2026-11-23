/* SEZIONE DEDICATA AI BADGE DI STATO */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class StatusBadge extends StatelessWidget {
  final Parcheggio parcheggio;

  const StatusBadge({super.key, required this.parcheggio});

  // static: la mappa riuserà gli stessi colori per i marker
  static Color colore(Occupazione o) => switch (o) {
        Occupazione.libero => AppColors.ok,
        Occupazione.quasiPieno => AppColors.warn,
        Occupazione.pieno => AppColors.full,
      };

  String get _testo {
    final pieno = parcheggio.occupazione == Occupazione.pieno;
    if (parcheggio.isBlu) {
      return pieno ? 'Pieno' : '${parcheggio.postiLiberi} liberi';
    }
    return pieno ? 'Occupato' : 'Libero';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: colore(parcheggio.occupazione),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(_testo, style: AppTextStyles.badge.copyWith(fontSize: 11)),
    );
  }
}