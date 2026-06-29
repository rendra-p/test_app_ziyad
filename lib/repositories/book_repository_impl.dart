import '../core/error/exceptions.dart';
import '../models/book_model.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import 'book_repository.dart';

class BookRepositoryImpl implements BookRepository {
  final ApiService _apiService;
  final LocalStorageService _localStorageService;

  BookRepositoryImpl(this._apiService, this._localStorageService);

  @override
  Future<List<BookModel>> getBooks() async {
    try {
      final response = await _apiService.getBooks();
      final books = response.docs;
      // Cache for offline support
      await _localStorageService.saveCache(books);
      return books;
    } catch (e) {
      // If network fails, try to return cached data
      final cachedBooks = _localStorageService.getCache();
      if (cachedBooks.isNotEmpty) {
        return cachedBooks;
      }
      // If no cache, throw the error
      throw ErrorHandler.handle(e);
    }
  }

  @override
  Future<void> saveFavorites(List<BookModel> favorites) async {
    await _localStorageService.saveFavorites(favorites);
  }

  @override
  List<BookModel> getFavorites() {
    return _localStorageService.getFavorites();
  }
}
