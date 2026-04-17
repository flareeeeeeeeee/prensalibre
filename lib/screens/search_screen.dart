import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../data/demo_categories.dart';
import '../data/demo_articles.dart';
import '../models/category.dart';
import '../providers/paywall_provider.dart';
import '../providers/articles_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  Category? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openArticle(BuildContext context, String articleId) {
    final paywall = context.read<PaywallProvider>();
    if (paywall.isPaywallActive) {
      Navigator.of(context).pushNamed('/paywall');
    } else {
      paywall.recordArticleRead();
      Navigator.of(context).pushNamed('/article', arguments: articleId);
    }
  }

  void _selectCategory(Category cat) {
    setState(() {
      _selectedCategory = cat;
      _query = '';
      _searchController.clear();
    });
  }

  void _clearCategory() {
    setState(() => _selectedCategory = null);
  }

  @override
  Widget build(BuildContext context) {
    final filteredArticles = _query.isEmpty
        ? []
        : demoArticles
            .where((a) =>
                a.title.toLowerCase().contains(_query.toLowerCase()) ||
                a.excerpt.toLowerCase().contains(_query.toLowerCase()) ||
                a.author.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    final categoryArticles = _selectedCategory == null
        ? []
        : demoArticles
            .where((a) => a.categoryId == _selectedCategory!.id)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Explorar',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.plDark,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() {
                _query = value;
                if (value.isNotEmpty) _selectedCategory = null;
              }),
              decoration: InputDecoration(
                hintText: 'Buscar noticias, temas, autores...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),

          // Category filter chip (when a category is selected)
          if (_selectedCategory != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _clearCategory,
                    child: Icon(Icons.arrow_back, size: 20,
                        color: AppColors.plDark),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _selectedCategory!.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: _selectedCategory!.color.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_selectedCategory!.icon,
                            size: 16, color: _selectedCategory!.color),
                        const SizedBox(width: 6),
                        Text(
                          _selectedCategory!.name,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _selectedCategory!.color,
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: _clearCategory,
                          child: Icon(Icons.close, size: 14,
                              color: _selectedCategory!.color),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${categoryArticles.length} articulos',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),

          // Content
          Expanded(
            child: _query.isNotEmpty
                ? _buildSearchResults(filteredArticles)
                : _selectedCategory != null
                    ? _buildCategoryResults(categoryArticles)
                    : _buildDefaultContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(List filteredArticles) {
    if (filteredArticles.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off,
                size: 48, color: AppColors.textTertiary),
            const SizedBox(height: 12),
            Text(
              'No se encontraron resultados para "$_query"',
              style: GoogleFonts.inter(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: filteredArticles.length,
      itemBuilder: (context, index) {
        final article = filteredArticles[index];
        return _SearchResultCard(
          article: article,
          onTap: () => _openArticle(context, article.id),
          query: _query,
        );
      },
    );
  }

  Widget _buildCategoryResults(List categoryArticles) {
    if (categoryArticles.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_selectedCategory!.icon,
                size: 48, color: AppColors.textTertiary),
            const SizedBox(height: 12),
            Text(
              'No hay articulos en ${_selectedCategory!.name}',
              style: GoogleFonts.inter(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: categoryArticles.length,
      itemBuilder: (context, index) {
        final article = categoryArticles[index];
        return _SearchResultCard(
          article: article,
          onTap: () => _openArticle(context, article.id),
        );
      },
    );
  }

  Widget _buildDefaultContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          // Trending section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 4),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AppColors.plDark, width: 2),
                    ),
                  ),
                  child: Text(
                    'TENDENCIAS',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.plDark,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Divider()),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ...demoArticles.take(5).toList().asMap().entries.map((entry) {
            final index = entry.key;
            final article = entry.value;
            return InkWell(
              onTap: () => _openArticle(context, article.id),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 28,
                      child: Text(
                        '#${index + 1}',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.plDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.title,
                            style: GoogleFonts.merriweather(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.plDark,
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            article.author,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 24),

          // Categories section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 4),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AppColors.plDark, width: 2),
                    ),
                  ),
                  child: Text(
                    'CATEGORIAS',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.plDark,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Divider()),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: demoCategories.length,
            itemBuilder: (context, index) {
              final cat = demoCategories[index];
              final count = demoArticles
                  .where((a) => a.categoryId == cat.id).length;
              return GestureDetector(
                onTap: () => _selectCategory(cat),
                child: Container(
                  decoration: BoxDecoration(
                    color: cat.color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cat.color.withOpacity(0.15)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(cat.icon, color: cat.color, size: 22),
                      const SizedBox(height: 4),
                      Text(
                        cat.name,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: cat.color,
                        ),
                      ),
                      if (count > 0)
                        Text(
                          '$count',
                          style: GoogleFonts.inter(
                            fontSize: 9,
                            color: AppColors.textTertiary,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

/// Search result card with thumbnail, title, excerpt, and metadata
class _SearchResultCard extends StatelessWidget {
  final dynamic article;
  final VoidCallback onTap;
  final String? query;

  const _SearchResultCard({
    required this.article,
    required this.onTap,
    this.query,
  });

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'hace ${diff.inHours}h';
    return DateFormat('d MMM', 'es').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category
                  Text(
                    (article.categoryId as String).toUpperCase(),
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.plDark,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Title
                  Text(
                    article.title,
                    style: GoogleFonts.merriweather(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.plDark,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Author + time
                  Text(
                    '${article.author}  •  ${_timeAgo(article.publishedAt)}',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: CachedNetworkImage(
                imageUrl: article.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: 80, height: 80, color: AppColors.shimmerBase,
                ),
                errorWidget: (_, __, ___) => Container(
                  width: 80, height: 80, color: AppColors.shimmerBase,
                  child: const Icon(Icons.image,
                      color: AppColors.textTertiary, size: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
