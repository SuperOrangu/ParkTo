/* SEZIONE DEDICATA AGLI UTILS PER I PARCHENGI */

import 'package:geolocator/geolocator.dart';

import '../models/filter.dart';
import '../models/parking.dart';
import 'location_service.dart';

double distanzaMetri(Posizione pos, Parcheggio p) =>
    Geolocator.distanceBetween(pos.lat, pos.lng, p.lat, p.lng);

// "180 m" oppure "1,2 km"
String formatDistanza(double metri) {
  if (metri < 1000) return '${metri.round()} m';
  return '${(metri / 1000).toStringAsFixed(1).replaceAll('.', ',')} km';
}

// "€1,50" oppure "€2" se la cifra è tonda
String formatEuro(double t) {
  final testo = t == t.truncateToDouble()
      ? t.toInt().toString()
      : t.toStringAsFixed(2).replaceAll('.', ',');
  return '€$testo';
}

// "€1,50/h" (card)
String formatTariffa(double t) => '${formatEuro(t)}/h';

// Filtra per tipo e testo, poi ordina per distanza
List<Parcheggio> filtraEOrdina(
  List<Parcheggio> tutti, {
  required Filtro filtro,
  required Posizione posizione,
  String ricerca = '',
}) {
  final q = ricerca.trim().toLowerCase();

  final risultato = tutti.where((p) {
    final okTipo = switch (filtro) {
      Filtro.tutti => true,
      Filtro.blu => p.isBlu,
      Filtro.gialli => p.isGiallo,
    };
    final okRicerca = q.isEmpty ||
        p.nome.toLowerCase().contains(q) ||
        p.via.toLowerCase().contains(q);
    return okTipo && okRicerca;
  }).toList();

  risultato.sort(
    (a, b) => distanzaMetri(posizione, a).compareTo(distanzaMetri(posizione, b)),
  );
  return risultato;
}