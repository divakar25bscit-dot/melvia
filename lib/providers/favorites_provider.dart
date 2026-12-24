import 'package:flutter/foundation.dart';
import '../models/instrument.dart';
import '../services/favorites_service.dart';

class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider(this._service);

  final FavoritesService _service;
  final Set<String> _ids = <String>{};
  bool _loaded = false;

  bool get isLoaded => _loaded;
  Set<String> get ids => Set.unmodifiable(_ids);
  int get count => _ids.length;

  Future<void> load() async {
    final stored = _service.loadFavorites();
    _ids
      ..clear()
      ..addAll(stored);
    _loaded = true;
    notifyListeners();
  }

  bool isFavorite(String id) => _ids.contains(id);

  Future<void> toggle(String id) async {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();
    await _service.saveFavorites(_ids.toList());
  }

  Future<void> remove(String id) async {
    if (_ids.remove(id)) {
      notifyListeners();
      await _service.saveFavorites(_ids.toList());
    }
  }

  Future<void> clear() async {
    if (_ids.isEmpty) return;
    _ids.clear();
    notifyListeners();
    await _service.saveFavorites(<String>[]);
  }

  List<Instrument> resolve(List<Instrument> all) {
    return all.where((i) => _ids.contains(i.id)).toList();
  }
}
