/* SEZIONE DEDICATA AL DETTAGLIO DEI POSTI BLU */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/parking_utils.dart';
import '../theme/app_colors.dart';
import '../widgets/detail_actions.dart';
import '../widgets/detail_header.dart';
import '../widgets/info_row.dart';
import '../widgets/status_badge.dart';

class BlueDetailScreen extends StatelessWidget {
  final Parcheggio parcheggio;
  final double? distanzaMetri;

  const BlueDetailScreen({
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
                              label: 'Occupazione',
                              trailing: StatusBadge(parcheggio: p),
                              valore:
                                  '${p.postiLiberi ?? 0} liberi su ${p.postiTotali ?? 0}',
                            ),
                            const Divider(height: 1, color: AppColors.border),
                            InfoRow(
                              label: 'Tariffa',
                              valore: p.tariffa == null
                                  ? '-'
                                  : '${formatEuro(p.tariffa!)} all’ora',
                            ),
                            const Divider(height: 1, color: AppColors.border),
                            InfoRow(label: 'Orari', valore: p.orari),
                            const Divider(height: 1, color: AppColors.border),
                            const InfoRow(
                              label: 'Tipo',
                              valore: 'Strisce blu e garage',
                            ),
                          ],
                        ),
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