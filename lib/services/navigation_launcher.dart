import 'package:url_launcher/url_launcher.dart';

import '../models/parking.dart';

// Apre Google Maps (app o browser) con le indicazioni verso il parcheggio.
// Ritorna false se non è riuscito ad aprire nulla.
Future<bool> apriNavigazione(Parcheggio p) {
  final uri = Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'destination': '${p.lat},${p.lng}',
    'travelmode': 'driving',
  });
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}