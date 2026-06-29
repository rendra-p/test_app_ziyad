import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../models/book_model.dart';
import '../widgets/book_image.dart';
import '../widgets/favorite_button.dart';

class DetailScreen extends StatelessWidget {
  final BookModel book;

  const DetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: book.key,
                child: BookImage(
                  imageUrl: book.coverUrl,
                  borderRadius: BorderRadius.zero,
                ),
              ),
            ),
            actions: [
              FavoriteButton(book: book),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: AppTextStyles.heading1,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'by ${book.authorDisplay}',
                    style: AppTextStyles.heading2.copyWith(
                      color: AppColors.primary,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildInfoChip(
                        Icons.calendar_today,
                        'Published: ${book.firstPublishYear ?? "N/A"}',
                      ),
                      const SizedBox(width: 12),
                      _buildInfoChip(
                        Icons.layers,
                        'Editions: ${book.editionCount ?? 0}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (book.languages != null && book.languages!.isNotEmpty) ...[
                    Text('Languages', style: AppTextStyles.labelLarge),
                    const SizedBox(height: 8),
                    Text(
                      book.languages!.join(', ').toUpperCase(),
                      style: AppTextStyles.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                  ],
                  if (book.firstSentence != null && book.firstSentence!.isNotEmpty) ...[
                    Text('First Sentence', style: AppTextStyles.labelLarge),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
                      ),
                      child: Text(
                        '"${book.firstSentence!.first}"',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontStyle: FontStyle.italic,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                  Text('Subjects', style: AppTextStyles.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (book.subjects ?? ['General']).take(10).map((subject) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.border.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          subject,
                          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Text(label, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}
