import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {
  Future<List<String>> load() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorites') ?? [];
  }

  Future<void> save(List<String> ids) async {
    var prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', ids);
  }
}
