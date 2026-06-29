import 'package:go_router/go_router.dart';
import '../models/book_model.dart';
import '../views/home_screen.dart';
import '../views/detail_screen.dart';
import '../views/favorite_screen.dart';
import '../views/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String detail = '/detail';
  static const String favorites = '/favorites';

  static final router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: detail,
        builder: (context, state) {
          final book = state.extra as BookModel;
          return DetailScreen(book: book);
        },
      ),
      GoRoute(
        path: favorites,
        builder: (context, state) => const FavoriteScreen(),
      ),
    ],
  );
}
