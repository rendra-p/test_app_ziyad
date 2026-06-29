import '../models/book_model.dart';

abstract class BookRepository {
  Future<List<BookModel>> getBooks();
  Future<void> saveFavorites(List<BookModel> favorites);
  List<BookModel> getFavorites();
}
