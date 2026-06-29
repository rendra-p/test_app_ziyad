import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../routes/app_routes.dart';
import '../viewmodels/book_viewmodel.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Menjalankan branding delay (minimal 2 detik) dan fetch API secara paralel.
    // Ini meningkatkan UX karena saat masuk ke Home, data sudah siap ditampilkan.
    await Future.wait([
      Future.delayed(AppConstants.splashDelay),
      context.read<BookViewModel>().fetchBooks(),
    ]);

    if (mounted) {
      // Pindah ke Home. Jika fetch sukses, Home akan langsung tampil.
      // Jika fetch gagal, Home akan menampilkan ErrorView (karena state error tersimpan di ViewModel).
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_stories,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: 24),
            Text(
              'Ziyad Book Explorer',
              style: AppTextStyles.heading1.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 48),
            // Loading indicator ditambahkan di Splash agar transisi ke Home lebih mulus (data sudah ready)
            const CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white70),
            ),
            const SizedBox(height: 16),
            Text(
              'Loading your library...',
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white70,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
