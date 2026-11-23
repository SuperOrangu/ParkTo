/* SEZIONE DEDICATA AI SERVIZI DI LOCALIZZAZIONE */

import 'package:geolocator/geolocator.dart';

class Posizione {
  final double lat;
  final double lng;
  final bool isFallback; // true = non è la posizione reale dell'utente

  const Posizione({required this.lat, required this.lng, this.isFallback = false});
}

class LocationService {
  LocationService._();

  // Piazza Castello, Torino: usata se non abbiamo una posizione valida
  static const Posizione torino =
      Posizione(lat: 45.0703, lng: 7.6869, isFallback: true);

  static const double _raggioMaxMetri = 50000; // 50 km

  static Future<Posizione> posizione() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return torino;

      var permesso = await Geolocator.checkPermission();
      if (permesso == LocationPermission.denied) {
        permesso = await Geolocator.requestPermission();
      }
      if (permesso == LocationPermission.denied ||
          permesso == LocationPermission.deniedForever) {
        return torino;
      }

      final p = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(timeLimit: const Duration(seconds: 8)),
      );

      // L'emulatore di default si trova in California: i parcheggi
      // sarebbero a 9.000 km. Se siamo troppo lontani, usiamo Torino.
      final distanza = Geolocator.distanceBetween(
        torino.lat, torino.lng, p.latitude, p.longitude,
      );
      if (distanza > _raggioMaxMetri) return torino;

      return Posizione(lat: p.latitude, lng: p.longitude);
    } catch (_) {
      return torino; // qualunque errore: l'app deve funzionare comunque
    }
  }
}