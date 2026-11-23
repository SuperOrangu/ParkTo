/* CARD PER IL PARCHENGO PIÙ VICINO A TE */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/parking_utils.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'portami_li_button.dart';
import 'status_badge.dart';

// La card evidenziata "Più vicino a te" della Home
class NearestCard extends StatelessWidget {
  final Parcheggio parcheggio;
  final double distanzaMetri;
  final VoidCallback onTap;
  final String? etichetta;

  const NearestCard({
    super.key,
    required this.parcheggio,
    required this.distanzaMetri,
    required this.onTap,
    this.etichetta,
  });

  @override
  Widget build(BuildContext context) {
    final p = parcheggio;

    // "180 m · €1,50/h"  oppure  "240 m · Riservato · Disabili"
    final info = [
      formatDistanza(distanzaMetri),
      if (p.isBlu && p.tariffa != null) formatTariffa(p.tariffa!),
      if (p.isGiallo && p.categoria != null) 'Riservato · ${p.categoria}',
    ].join(' · ');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (etichetta != null) ...[
              Text(
                etichetta!,
                style: AppTextStyles.tab.copyWith(
                  color: AppColors.primary,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 8),
              ],
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Text(p.nome, style: AppTextStyles.section)),
                  const SizedBox(width: 8),
                  StatusBadge(parcheggio: p),
                ],
              ),
              const SizedBox(height: 4),
              Text(info, style: AppTextStyles.bodyMuted),
              const SizedBox(height: 14),
              PortamiLiButton(parcheggio: p),
            ],
          ),
        ),
      ),
    );
  }
}