/* SEZIONE DEDICATA ALLA NAVIGAZIONE */

import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/location_service.dart';
import '../services/parking_service.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'list_screen.dart';
import 'map_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final ParkingService _service = ParkingService();
  late Future<(List<Parcheggio>, Posizione)> _dati;
  int _indiceCorrente = 0;

  @override
  void initState() {
    super.initState();
    _dati = _carica();
  }

  // Le due operazioni partono insieme; il risultato è una coppia (record)
  Future<(List<Parcheggio>, Posizione)> _carica() =>
      (_service.getParcheggi(), LocationService.posizione()).wait;

  void _ricarica() => setState(() => _dati = _carica());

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

          final (parcheggi, posizione) = snapshot.data!;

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
      bottomNavigationBar: NavigationBar(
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
    );
  }
}
