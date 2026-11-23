/* AZIONI PER LO SCHERMO DI DETTAGLIO */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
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
        OutlinedButton(
          onPressed: () {
            // TODO Fase 4: salvare/rimuovere dai preferiti (SharedPreferences)
          },
          child: const Text('Aggiungi ai preferiti'),
        ),
      ],
    );
  }
}