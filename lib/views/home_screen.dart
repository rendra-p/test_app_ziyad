import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../routes/app_routes.dart';
import '../viewmodels/book_viewmodel.dart';
import '../widgets/book_card.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookViewModel>().fetchBooks();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ziyad Book Explorer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: AppColors.favorite),
            onPressed: () => context.push(AppRoutes.favorites),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                context.read<BookViewModel>().searchBooks(value);
              },
              decoration: InputDecoration(
                hintText: 'Search by title or author...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    context.read<BookViewModel>().searchBooks('');
                  },
                ),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
        ),
      ),
      body: Consumer<BookViewModel>(
        builder: (context, viewModel, child) {
          switch (viewModel.state) {
            case BookState.loading:
              return const LoadingWidget();
            case BookState.error:
              return ErrorView(
                message: viewModel.errorMessage,
                onRetry: () => viewModel.fetchBooks(),
              );
            case BookState.loaded:
              if (viewModel.books.isEmpty) {
                return const Center(child: Text('No books found'));
              }
              return RefreshIndicator(
                onRefresh: () => viewModel.fetchBooks(),
                child: ListView.builder(
                  itemCount: viewModel.books.length,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemBuilder: (context, index) {
                    final book = viewModel.books[index];
                    return BookCard(
                      book: book,
                      onTap: () => context.push(AppRoutes.detail, extra: book),
                    );
                  },
                ),
              );
            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
