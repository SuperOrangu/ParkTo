/* SEZIONE DEDICATA AL DETTAGLIO DEI POSTI GIALLI */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/detail_actions.dart';
import '../widgets/detail_header.dart';
import '../widgets/info_row.dart';
import '../widgets/status_badge.dart';

class YellowDetailScreen extends StatelessWidget {
  final Parcheggio parcheggio;
  final double? distanzaMetri;

  const YellowDetailScreen({
    super.key,
    required this.parcheggio,
    this.distanzaMetri,
  });

  @override
  Widget build(BuildContext context) {
    final p = parcheggio;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const ClampingScrollPhysics(),
                  children: [
                    DetailHeader(parcheggio: p, distanzaMetri: distanzaMetri),
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            InfoRow(
                              label: 'Stato posto',
                              trailing: StatusBadge(parcheggio: p),
                            ),
                            const Divider(height: 1, color: AppColors.border),
                            InfoRow(
                              label: 'Categoria',
                              valore: p.categoria ?? '-',
                            ),
                            const Divider(height: 1, color: AppColors.border),
                            // Nel JSON la "validità" dei gialli è il campo orari
                            InfoRow(label: 'Validità', valore: p.orari),
                            const Divider(height: 1, color: AppColors.border),
                            const InfoRow(
                              label: 'Tipo',
                              valore: 'Strisce gialle',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Avviso permesso
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.warn.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: AppColors.warn,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Posto riservato: serve un permesso valido.',
                              style: AppTextStyles.body,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              DetailActions(parcheggio: p),
            ],
          ),
        ),
      ),
    );
  }
}