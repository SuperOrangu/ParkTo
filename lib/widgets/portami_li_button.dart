/* BOTTONE "PORTAMI LÌ" PER APRIRE LA NAVIGAZIONE */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/navigation_launcher.dart';

class PortamiLiButton extends StatelessWidget {
  final Parcheggio parcheggio;

  const PortamiLiButton({super.key, required this.parcheggio});

  Future<void> _apri(BuildContext context) async {
    // Prendo il messenger PRIMA dell'await (il context potrebbe non essere
    // più valido dopo l'attesa)
    final messenger = ScaffoldMessenger.of(context);

    var aperto = false;
    try {
      aperto = await apriNavigazione(parcheggio);
    } catch (_) {
      aperto = false;
    }

    if (!aperto) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Impossibile aprire Google Maps')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _apri(context),
      child: const Text('Portami lì'),
    );
  }
}