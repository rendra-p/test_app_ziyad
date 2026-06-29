import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../repositories/book_repository.dart';

enum BookState { initial, loading, loaded, error }

class BookViewModel extends ChangeNotifier {
  final BookRepository _repository;

  BookViewModel(this._repository);

  BookState _state = BookState.initial;
  BookState get state => _state;

  List<BookModel> _books = [];
  List<BookModel> _filteredBooks = [];
  List<BookModel> get books => _filteredBooks;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  String _searchQuery = '';
  bool _isFetching = false;

  Future<void> fetchBooks({bool isRefresh = false}) async {
    // 1. Guard: Jika sedang fetching, abaikan panggilan baru (Mencegah double call)
    if (_isFetching) return;
    
    // 2. Guard: Jika data sudah ada dan bukan refresh, jangan panggil API lagi
    if (!isRefresh && _books.isNotEmpty && _state == BookState.loaded) return;

    _isFetching = true;
    _state = BookState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      debugPrint('ZiyadBook: Start fetching books...');
      _books = await _repository.getBooks();
      _applySearch();
      _state = BookState.loaded;
      debugPrint('ZiyadBook: Fetch success, count: ${_books.length}');
    } catch (e, stackTrace) {
      debugPrint('ZiyadBook Error: $e');
      debugPrint('ZiyadBook StackTrace: $stackTrace');
      
      // Jika terjadi TypeError (biasanya karena parsing JSON gagal)
      if (e is TypeError) {
        _errorMessage = 'Data format error. The API might have changed.';
      } else {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
      }
      
      _state = BookState.error;
    } finally {
      _isFetching = false;
      notifyListeners();
    }
  }

  void searchBooks(String query) {
    _searchQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredBooks = List.from(_books);
    } else {
      _filteredBooks = _books
          .where((book) =>
              book.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              (book.authorName?.any((author) =>
                      author.toLowerCase().contains(_searchQuery.toLowerCase())) ??
                  false))
          .toList();
    }
  }
}
