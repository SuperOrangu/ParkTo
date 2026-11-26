# ParkTo

A Flutter app for finding free parking spots in Turin: it shows the
nearest spots, a map, the details of each parking spot, and lets you
save your favorites.

## Idea
ParkTo distinguishes two types of parking:
- **Blue lines** (car parks and garages): occupancy (X free out of N), rate and opening hours.
- **Yellow lines** (reserved spots): free/occupied status, category and validity.

From the Home screen you can find the nearest parking spot, from the Map you can tap the
markers, and from the List you can filter by type, with parking spots sorted by distance. The "Portami lì" ("Take me there") button opens Google Maps with directions.

## Screens
Home · Map · List · Blue detail · Yellow detail · Favorites
(navigation with a 4-tab NavigationBar + IndexedStack).

## Endpoint used
`GET https://raw.githubusercontent.com/SuperOrangu/ParkTo/refs/heads/main/data/parking.json`
JSON hosted on GitHub (file `data/parking.json`, 5 sample parking spots in Turin).
Handled states: loading (spinner), error and a "Riprova" ("Retry") button, 10 s timeout.

## Technologies
`http`, `flutter_map` + `latlong2` (OpenStreetMap, no API key needed),
`geolocator`, `shared_preferences` (favorites saved locally),
`url_launcher`. Automatic light/dark theme.

## Getting started
```
flutter pub get
flutter run
```

## Notes
- The data is sample data (not real-time).
- Tests: `flutter test` (2 widget tests).