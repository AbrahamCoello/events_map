import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _selectedMoodKey = 'selected_mood';
  static const String _filtersKey = 'filters';
  static const String _hasSeenOnboardingKey = 'has_seen_onboarding';

  static Future<void> saveSelectedMood(String mood) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_selectedMoodKey, mood);
  }

  static Future<String?> getSelectedMood() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_selectedMoodKey);
  }

  static Future<void> saveFilters(Map<String, bool> filters) async {
    final prefs = await SharedPreferences.getInstance();
    final filterStrings = filters.map((key, value) => MapEntry(key, value.toString()));
    await prefs.setString(_filtersKey, filterStrings.entries.map((e) => '${e.key}:${e.value}').join(','));
  }

  static Future<Map<String, bool>> getFilters() async {
    final prefs = await SharedPreferences.getInstance();
    final filtersString = prefs.getString(_filtersKey);
    if (filtersString == null) {
      return {'planta': false, 'ac': false, 'zelle': false};
    }
    
    final Map<String, bool> filters = {};
    for (final pair in filtersString.split(',')) {
      final parts = pair.split(':');
      if (parts.length == 2) {
        filters[parts[0]] = parts[1] == 'true';
      }
    }
    return filters.isEmpty ? {'planta': false, 'ac': false, 'zelle': false} : filters;
  }

  static Future<void> setHasSeenOnboarding(bool hasSeen) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasSeenOnboardingKey, hasSeen);
  }

  static Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasSeenOnboardingKey) ?? false;
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}