import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class FavoritesService {
  FavoritesService(this._prefs);

  final SharedPreferences _prefs;

  static Future<FavoritesService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return FavoritesService(prefs);
  }

  List<String> loadFavorites() {
    return _prefs.getStringList(AppConstants.favoritesKey) ?? <String>[];
  }

  Future<void> saveFavorites(List<String> ids) async {
    await _prefs.setStringList(AppConstants.favoritesKey, ids);
  }
}
