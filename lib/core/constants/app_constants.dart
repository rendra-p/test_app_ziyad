class AppConstants {
  static const String baseUrl = 'https://openlibrary.org';
  static const String searchEndpoint = '/search.json';
  static const String coverBaseUrl = 'https://covers.openlibrary.org/b/id/';
  
  static const String prefFavoriteKey = 'favorite_books';
  
  static const Duration splashDelay = Duration(seconds: 2);
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
