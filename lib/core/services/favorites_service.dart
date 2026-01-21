import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_venues';

  static Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];
    return favorites.map((id) => int.parse(id)).toList();
  }

  static Future<void> addFavorite(int venueId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    if (!favorites.contains(venueId)) {
      favorites.add(venueId);
      await prefs.setStringList(_favoritesKey, favorites.map((id) => id.toString()).toList());
    }
  }

  static Future<void> removeFavorite(int venueId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    favorites.remove(venueId);
    await prefs.setStringList(_favoritesKey, favorites.map((id) => id.toString()).toList());
  }

  static Future<bool> isFavorite(int venueId) async {
    final favorites = await getFavorites();
    return favorites.contains(venueId);
  }

  static Future<void> toggleFavorite(int venueId) async {
    if (await isFavorite(venueId)) {
      await removeFavorite(venueId);
    } else {
      await addFavorite(venueId);
    }
  }
}