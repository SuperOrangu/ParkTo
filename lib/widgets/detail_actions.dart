/* AZIONI PER LO SCHERMO DI DETTAGLIO */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/favorites_service.dart';
import 'portami_li_button.dart';

class DetailActions extends StatelessWidget {
  final Parcheggio parcheggio;

  const DetailActions({super.key, required this.parcheggio});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        PortamiLiButton(parcheggio: parcheggio),
        const SizedBox(height: 10),
        // ListenableBuilder si ridisegna ogni volta che il servizio notifica
        ListenableBuilder(
          listenable: FavoritesService.instance,
          builder: (context, _) {
            final preferito =
                FavoritesService.instance.isPreferito(parcheggio.id);
            return OutlinedButton(
              onPressed: () => FavoritesService.instance.toggle(parcheggio.id),
              child: Text(
                preferito ? 'Rimuovi dai preferiti' : 'Aggiungi ai preferiti',
              ),
            );
          },
        ),
      ],
    );
  }
}