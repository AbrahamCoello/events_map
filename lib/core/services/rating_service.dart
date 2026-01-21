import 'package:shared_preferences/shared_preferences.dart';

class RatingService {
  static const String _keyPrefix = 'venue_rating_';

  static Future<double?> getUserRating(int venueId) async {
    final prefs = await SharedPreferences.getInstance();
    final rating = prefs.getDouble('$_keyPrefix$venueId');
    return rating;
  }

  static Future<void> setUserRating(int venueId, double rating) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_keyPrefix$venueId', rating);
  }

  static Future<void> removeUserRating(int venueId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_keyPrefix$venueId');
  }
}