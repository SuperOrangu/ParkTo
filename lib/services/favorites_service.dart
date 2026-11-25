/* SEZIONE DEDICATA AI PREFERITI */

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();
  static final FavoritesService instance = FavoritesService._();

  static const _chiave = 'preferiti_ids';

  SharedPreferences? _prefs;
  final Set<int> _ids = {};

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final salvati = _prefs!.getStringList(_chiave) ?? [];
    _ids
      ..clear()
      ..addAll(salvati.map(int.tryParse).whereType<int>());
    notifyListeners();
  }

  Set<int> get ids => Set<int>.unmodifiable(_ids);

  bool isPreferito(int id) => _ids.contains(id);

  Future<void> toggle(int id) async {
    if (!_ids.remove(id)) _ids.add(id);
    notifyListeners();
    await _prefs?.setStringList(
      _chiave,
      _ids.map((e) => e.toString()).toList(),
    );
  }
}
