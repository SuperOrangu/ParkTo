/* SEZIONE DEDICATA ALLA NAVIGAZIONE */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/location_service.dart';
import '../services/parking_service.dart';
import '../widgets/location_banner.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'list_screen.dart';
import 'map_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> with WidgetsBindingObserver {
  final ParkingService _service = ParkingService();
  late Future<(List<Parcheggio>, Posizione)> _dati;
  Posizione? _posizione; // posizione corrente (può cambiare senza ricaricare i dati)
  int _indiceCorrente = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _dati = _carica();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Quando l'utente torna nell'app (ad esempio dalle impostazioni), ricontrolliamo
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        (_posizione?.serveAzioneUtente ?? false)) {
      _aggiornaPosizione();
    }
  }

  // Le due operazioni partono insieme; il risultato è una coppia (record)
  Future<(List<Parcheggio>, Posizione)> _carica() async {
    final risultato =
        await (_service.getParcheggi(), LocationService.posizione()).wait;
    if (mounted) setState(() => _posizione = risultato.$2);
    return risultato;
  }

  // Aggiorna SOLO la posizione: i tab non perdono lo stato
  Future<void> _aggiornaPosizione({bool chiediPermesso = false}) async {
    final nuova =
        await LocationService.posizione(chiediPermesso: chiediPermesso);
    if (mounted) setState(() => _posizione = nuova);
  }

  void _ricarica() => setState(() {
    _posizione = null;
    _dati = _carica();
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<(List<Parcheggio>, Posizione)>(
        future: _dati,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Impossibile caricare i parcheggi'),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: 160,
                    child: ElevatedButton(
                      onPressed: _ricarica,
                      child: const Text('Riprova'),
                    ),
                  ),
                ],
              ),
            );
          }

          final (parcheggi, posizioneIniziale) = snapshot.data!;
          final posizione = _posizione ?? posizioneIniziale;

          return IndexedStack(
            index: _indiceCorrente,
            children: [
              HomeScreen(
                parcheggi: parcheggi,
                posizione: posizione,
                onVediTutti: () => setState(() => _indiceCorrente = 2),
              ),
              MapScreen(parcheggi: parcheggi, posizione: posizione),
              ListScreen(parcheggi: parcheggi, posizione: posizione),
              FavoritesScreen(parcheggi: parcheggi, posizione: posizione),
            ],
          );
        },
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_posizione?.serveAzioneUtente ?? false)
            LocationBanner(
              motivo: _posizione!.motivo!,
              onConsenti: () => _aggiornaPosizione(chiediPermesso: true),
            ),
          NavigationBar(
            selectedIndex: _indiceCorrente,
            onDestinationSelected: (int nuovoIndice) {
              setState(() {
                _indiceCorrente = nuovoIndice;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.map_outlined),
                selectedIcon: Icon(Icons.map),
                label: 'Mappa',
              ),
              NavigationDestination(
                icon: Icon(Icons.list_alt_outlined),
                selectedIcon: Icon(Icons.list_alt),
                label: 'Lista',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: 'Preferiti',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
