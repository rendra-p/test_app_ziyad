import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../repositories/book_repository.dart';

class FavoriteViewModel extends ChangeNotifier {
  final BookRepository _repository;

  FavoriteViewModel(this._repository) {
    _loadFavorites();
  }

  List<BookModel> _favorites = [];
  List<BookModel> get favorites => _favorites;

  void _loadFavorites() {
    _favorites = _repository.getFavorites();
    notifyListeners();
  }

  bool isFavorite(String key) {
    return _favorites.any((book) => book.key == key);
  }

  Future<void> toggleFavorite(BookModel book) async {
    if (isFavorite(book.key)) {
      _favorites.removeWhere((item) => item.key == book.key);
    } else {
      _favorites.add(book);
    }
    await _repository.saveFavorites(_favorites);
    notifyListeners();
  }
}
