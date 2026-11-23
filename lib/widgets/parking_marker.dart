/* PALLINO DI UN PARCHEGGIO SULLA MAPPA */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'status_badge.dart';

// Il "pallino" disegnato sulla mappa per un parcheggio
class ParkingMarker extends StatelessWidget {
  final Parcheggio parcheggio;
  final bool selezionato;

  const ParkingMarker({
    super.key,
    required this.parcheggio,
    this.selezionato = false,
  });

  @override
  Widget build(BuildContext context) {
    final giallo = parcheggio.isGiallo;

    // Blu: colore secondo l'occupazione. Giallo: sempre grigio.
    final colore = giallo
        ? AppColors.gray
        : StatusBadge.colore(parcheggio.occupazione);

    return AnimatedScale(
      scale: selezionato ? 1.25 : 1,
      duration: const Duration(milliseconds: 150),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colore,
          // Quadrato arrotondato per i gialli, cerchio per i blu
          shape: giallo ? BoxShape.rectangle : BoxShape.circle,
          borderRadius: giallo ? BorderRadius.circular(8) : null,
          border: Border.all(color: Colors.white, width: selezionato ? 4 : 2),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 4),
          ],
        ),
        child: Text('P', style: AppTextStyles.badge.copyWith(fontSize: 16)),
      ),
    );
  }
}