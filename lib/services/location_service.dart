/* SEZIONE DEDICATA AI SERVIZI DI LOCALIZZAZIONE */

import 'package:geolocator/geolocator.dart';

// Perché stiamo usando Torino invece della posizione vera
enum MotivoFallback {
  servizioDisattivato, // GPS spento nel telefono
  permessoNegato, // l'utente ha detto "no" (si può richiedere ancora)
  permessoNegatoPerSempre, // "non chiedere più": solo dalle impostazioni
  troppoLontano, // es. emulatore in California
  errore, // timeout o altro
}

class Posizione {
  final double lat;
  final double lng;
  final MotivoFallback? motivo; // null = posizione reale

  const Posizione({required this.lat, required this.lng, this.motivo});

  bool get isFallback => motivo != null;

  // true solo se l'utente PUÒ risolvere il problema: allora mostriamo il banner
  bool get serveAzioneUtente =>
      motivo == MotivoFallback.servizioDisattivato ||
      motivo == MotivoFallback.permessoNegato ||
      motivo == MotivoFallback.permessoNegatoPerSempre;
}

class LocationService {
  LocationService._();

  // Piazza Castello, Torino
  static const double _latTorino = 45.0703;
  static const double _lngTorino = 7.6869;
  static const double _raggioMaxMetri = 50000; // 50 km

  static Posizione _torino(MotivoFallback motivo) =>
      Posizione(lat: _latTorino, lng: _lngTorino, motivo: motivo);

  // chiediPermesso = false: controlla soltanto, senza mostrare il popup
  static Future<Posizione> posizione({bool chiediPermesso = true}) async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return _torino(MotivoFallback.servizioDisattivato);
      }

      var permesso = await Geolocator.checkPermission();
      if (permesso == LocationPermission.denied && chiediPermesso) {
        permesso = await Geolocator.requestPermission();
      }
      if (permesso == LocationPermission.deniedForever) {
        return _torino(MotivoFallback.permessoNegatoPerSempre);
      }
      if (permesso == LocationPermission.denied) {
        return _torino(MotivoFallback.permessoNegato);
      }

      final p = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(timeLimit: const Duration(seconds: 8)),
      );

      final distanza = Geolocator.distanceBetween(
        _latTorino, _lngTorino, p.latitude, p.longitude,
      );
      if (distanza > _raggioMaxMetri) {
        return _torino(MotivoFallback.troppoLontano);
      }

      return Posizione(lat: p.latitude, lng: p.longitude);
    } catch (_) {
      return _torino(MotivoFallback.errore);
    }
  }
}