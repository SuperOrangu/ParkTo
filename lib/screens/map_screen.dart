/* SEZIONE MAPPA */

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' show LatLng;
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/filter.dart';
import '../models/parking.dart';
import '../services/location_service.dart';
import '../services/parking_utils.dart';
import '../widgets/nearest_card.dart';
import '../widgets/parking_marker.dart';
import 'detail.dart';

class MapScreen extends StatefulWidget {
  final List<Parcheggio> parcheggi;
  final Posizione posizione;

  const MapScreen({
    super.key,
    required this.parcheggi,
    required this.posizione,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  String _ricerca = '';
  int? _selezionatoId; // null = nessun marker selezionato

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _seleziona(Parcheggio p) {
    setState(() => _selezionatoId = p.id);
    // Centra la mappa sul marker toccato, mantenendo lo zoom attuale
    _mapController.move(LatLng(p.lat, p.lng), _mapController.camera.zoom);
  }

  @override
  Widget build(BuildContext context) {
    final pos = widget.posizione;

    // I marker visibili dipendono dalla ricerca
    final visibili = filtraEOrdina(
      widget.parcheggi,
      filtro: Filtro.tutti,
      posizione: pos,
      ricerca: _ricerca,
    );

    // Se la ricerca nasconde il marker selezionato, la card sparisce
    final selezionato =
        visibili.where((p) => p.id == _selezionatoId).firstOrNull;

    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(pos.lat, pos.lng),
              initialZoom: 15,
              // Tocco sulla mappa vuota: chiude la card
              onTap: (_, _) => setState(() => _selezionatoId = null),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.park_to',
              ),
              MarkerLayer(
                markers: visibili.map((p) {
                  return Marker(
                    point: LatLng(p.lat, p.lng),
                    width: 44,
                    height: 44,
                    child: GestureDetector(
                      onTap: () => _seleziona(p),
                      child: ParkingMarker(
                        parcheggio: p,
                        selezionato: p.id == _selezionatoId,
                      ),
                    ),
                  );
                }).toList(),
              ),
              // Obbligatoria per la licenza dei dati OpenStreetMap
              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution(
                    'OpenStreetMap contributors',
                    onTap: () => launchUrl(
                      Uri.parse('https://openstreetmap.org/copyright'),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Barra "Cerca un indirizzo" sopra la mappa
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (testo) => setState(() => _ricerca = testo),
                decoration: const InputDecoration(
                  hintText: 'Cerca un indirizzo',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
          ),

          // Card in basso al tocco di un marker
          if (selezionato != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: NearestCard(
                parcheggio: selezionato,
                distanzaMetri: distanzaMetri(pos, selezionato),
                onTap: () => apriDettaglio(
                  context,
                  selezionato,
                  distanzaMetri: distanzaMetri(pos, selezionato),
                ),
              ),
            ),

          // Ricerca senza risultati: avviso in basso
          if (visibili.isEmpty)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Nessun risultato trovato per "$_ricerca"',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}