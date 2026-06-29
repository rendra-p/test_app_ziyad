import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Internal project imports
import 'core/network/dio_client.dart';
import 'core/theme/app_theme.dart';
import 'repositories/book_repository_impl.dart';
import 'routes/app_routes.dart';
import 'services/api_service.dart';
import 'services/local_storage_service.dart';
import 'viewmodels/book_viewmodel.dart';
import 'viewmodels/favorite_viewmodel.dart';

/// Ziyad Book Explorer - Entry Point
void main() async {
  // 1. Inisialisasi binding Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inisialisasi SharedPreferences secara async
  final sharedPreferences = await SharedPreferences.getInstance();

  // 3. Setup Dependencies
  final dioClient = DioClient();
  final apiService = ApiService(dioClient);
  final localStorageService = LocalStorageService(sharedPreferences);
  final bookRepository = BookRepositoryImpl(apiService, localStorageService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BookViewModel(bookRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteViewModel(bookRepository),
        ),
      ],
      child: const ZiyadBookApp(),
    ),
  );
}

class ZiyadBookApp extends StatelessWidget {
  const ZiyadBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Ziyad Book Explorer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRoutes.router,
    );
  }
}
