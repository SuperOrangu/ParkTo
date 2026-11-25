import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:park_to/main.dart';
import 'package:park_to/models/parking.dart';
import 'package:park_to/screens/favorites_screen.dart';
import 'package:park_to/services/favorites_service.dart';
import 'package:park_to/services/location_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('shows the parking screen while loading', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ParkToApp());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows saved parking in favorites', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'preferiti_ids': ['1'],
    });
    await FavoritesService.instance.init();

    const parcheggio = Parcheggio(
      id: 1,
      nome: 'Parcheggio Test',
      via: 'Via Test',
      lat: 45.0703,
      lng: 7.6869,
      tipo: 'blu',
      orari: '24 ore',
      postiLiberi: 10,
      postiTotali: 20,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: FavoritesScreen(
          parcheggi: [parcheggio],
          posizione: Posizione(lat: 45.0703, lng: 7.6869),
        ),
      ),
    );

    expect(find.text('Preferiti'), findsOneWidget);
    expect(find.text('Parcheggio Test'), findsOneWidget);
  });
}
