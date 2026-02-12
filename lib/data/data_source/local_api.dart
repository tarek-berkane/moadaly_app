import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalApi {
  late SharedPreferences _preferences;

  static const _bookmark_key = "BOOKMARK_KEY";
  static const _grade_prefix_key = "grades_";

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  Future<void> close() async {
    //
  }

  // MARK: Bookmark
  Future<List<String>> getBookmarkItems() async {
    return _preferences.getStringList(_bookmark_key) ?? [];
  }

  Future<void> addToBookmark(String programKey) async {
    List<String> data = _preferences.getStringList(_bookmark_key) ?? [];
    if (data.contains(programKey) == false) {
      data.add(programKey);
      await _preferences.setStringList(_bookmark_key, data);
    }
  }

  Future<void> removeFromBookmark(String programKey) async {
    List<String> data = _preferences.getStringList(_bookmark_key) ?? [];
    data.remove(programKey);
    await _preferences.setStringList(_bookmark_key, data);
  }

  Future<void> removeAllBookmarkItems() async {
    await _preferences.setStringList(_bookmark_key, []);
  }

  // MARK: Grade
  Future<void> saveGrade(String programCode, Map<String, dynamic> data) async {
    await _preferences.setString('$_grade_prefix_key$programCode', jsonEncode(data));
  }

  Future<Map<String, dynamic>?> loadGrade(String programCode) async {
    var rawData = _preferences.getString('$_grade_prefix_key$programCode');
    if (rawData != null) {
      return Map<String, dynamic>.from(jsonDecode(rawData));
    }
    return null;
  }

  Future<void> clearGrade(String programCode) async {
    await _preferences.remove('$_grade_prefix_key$programCode');
  }
}
