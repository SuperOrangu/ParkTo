/* SEZIONE DEDICATA ALLA CARD DEI PARCHENGI */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/parking_utils.dart';
import '../theme/app_text_styles.dart';
import 'status_badge.dart';

class ParkingCard extends StatelessWidget {
  final Parcheggio parcheggio;
  final double? distanzaMetri;
  final VoidCallback onTap;

  const ParkingCard({
    super.key,
    required this.parcheggio,
    required this.onTap,
    this.distanzaMetri,
  });

  @override
  Widget build(BuildContext context) {
    // "Via Roma 12 · 180 m"
    final sottotitolo = [
      parcheggio.via,
      if (distanzaMetri != null) formatDistanza(distanzaMetri!),
    ].join(' · ');

    return Card(
      clipBehavior: Clip.antiAlias, // l'effetto tocco resta dentro gli angoli
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(parcheggio.nome, style: AppTextStyles.cardTitle),
                    const SizedBox(height: 3),
                    Text(sottotitolo, style: AppTextStyles.cardSubtitle(context)),
                    if (parcheggio.isGiallo) ...[
                      const SizedBox(height: 2),
                      Text(
                        'Riservato · ${parcheggio.categoria ?? ''}',
                        style: AppTextStyles.cardSubtitle(context),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (parcheggio.isBlu && parcheggio.tariffa != null) ...[
                    Text(
                      formatTariffa(parcheggio.tariffa!),
                      style: AppTextStyles.cardSubtitle(context),
                    ),
                    const SizedBox(height: 6),
                  ],
                  StatusBadge(parcheggio: parcheggio),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}