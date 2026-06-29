import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/book_model.dart';
import '../viewmodels/favorite_viewmodel.dart';

class FavoriteButton extends StatelessWidget {
  final BookModel book;

  const FavoriteButton({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteViewModel>(
      builder: (context, viewModel, child) {
        final isFav = viewModel.isFavorite(book.key);
        return IconButton(
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? AppColors.favorite : AppColors.textSecondary,
          ),
          onPressed: () => viewModel.toggleFavorite(book),
        );
      },
    );
  }
}
