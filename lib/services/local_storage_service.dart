import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../models/book_model.dart';

class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  Future<void> saveFavorites(List<BookModel> favorites) async {
    final List<String> encodedList = favorites
        .map((book) => json.encode(book.toJson()))
        .toList();
    await _prefs.setStringList(AppConstants.prefFavoriteKey, encodedList);
  }

  List<BookModel> getFavorites() {
    final List<String>? encodedList = _prefs.getStringList(AppConstants.prefFavoriteKey);
    if (encodedList == null) return [];
    
    return encodedList
        .map((item) => BookModel.fromJson(json.decode(item)))
        .toList();
  }

  Future<void> saveCache(List<BookModel> books) async {
    final List<String> encodedList = books
        .map((book) => json.encode(book.toJson()))
        .toList();
    await _prefs.setStringList('cached_books', encodedList);
  }

  List<BookModel> getCache() {
    final List<String>? encodedList = _prefs.getStringList('cached_books');
    if (encodedList == null) return [];
    
    return encodedList
        .map((item) => BookModel.fromJson(json.decode(item)))
        .toList();
  }
}
