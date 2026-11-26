/* SEZIONE PREFERITI */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/favorites_service.dart';
import '../services/location_service.dart';
import '../services/parking_utils.dart';
import '../theme/app_text_styles.dart';
import '../widgets/parking_card.dart';
import '../widgets/empty_state.dart';
import 'detail.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Parcheggio> parcheggi;
  final Posizione posizione;

  const FavoritesScreen({
    super.key,
    required this.parcheggi,
    required this.posizione,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: FavoritesService.instance,
          builder: (context, _) {
            final preferiti =
                parcheggi
                    .where((p) => FavoritesService.instance.isPreferito(p.id))
                    .toList()
                  ..sort(
                    (a, b) => distanzaMetri(
                      posizione,
                      a,
                    ).compareTo(distanzaMetri(posizione, b)),
                  );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text('Preferiti', style: AppTextStyles.titleScreen),
                ),
                Expanded(
                  child: preferiti.isEmpty
                      ? const EmptyState(
                          icona: Icons.favorite_border,
                          titolo: "Nessun preferito",
                          messaggio: "Apri un parcheggio e tocca Aggiungi ai preferiti.",
                        )
                      : ListView.separated(
                          physics: const ClampingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          itemCount: preferiti.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, i) {
                            final p = preferiti[i];
                            return ParkingCard(
                              parcheggio: p,
                              distanzaMetri: distanzaMetri(posizione, p),
                              onTap: () => apriDettaglio(
                                context,
                                p,
                                distanzaMetri: distanzaMetri(posizione, p),
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
