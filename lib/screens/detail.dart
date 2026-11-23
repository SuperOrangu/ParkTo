/* SEZIONE DEDICATA AL DETTAGLIO */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import 'blue_detail_screen.dart';
import 'yellow_detail_screen.dart';

void apriDettaglio(
  BuildContext context,
  Parcheggio parcheggio, {
  double? distanzaMetri,
}) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => parcheggio.isGiallo
          ? YellowDetailScreen(
              parcheggio: parcheggio,
              distanzaMetri: distanzaMetri,
            )
          : BlueDetailScreen(
              parcheggio: parcheggio,
              distanzaMetri: distanzaMetri,
            ),
    ),
  );
}