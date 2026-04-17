import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../models/article.dart';
import '../../theme/app_theme.dart';
import '../../data/demo_categories.dart';
import '../../providers/articles_provider.dart';
import 'package:intl/intl.dart';

class FeedCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const FeedCard({
    super.key,
    required this.article,
    required this.onTap,
  });

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'hace ${diff.inHours}h';
    return DateFormat('d MMM', 'es').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final category = demoCategories.firstWhere(
      (c) => c.id == article.categoryId,
      orElse: () => demoCategories.first,
    );
    final articlesProvider = context.watch<ArticlesProvider>();
    final isBookmarked = articlesProvider.isBookmarked(article.id);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        padding: const EdgeInsets.symmetric(vertical: 14),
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
                  // Category (orange uppercase like PL website)
                  Row(
                    children: [
                      Text(
                        category.name.toUpperCase(),
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: article.isGuateVision
                              ? AppColors.gvTeal
                              : AppColors.plOrange,
                          letterSpacing: 0.8,
                        ),
                      ),
                      if (article.isBreaking) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.plAlert,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'ÚLTIMA HORA',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: AppColors.plAlert,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Title - serif like the real website
                  Text(
                    article.title,
                    style: GoogleFonts.merriweather(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.plDark,
                      height: 1.3,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  // Excerpt
                  Text(
                    article.excerpt,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Author + time + actions
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          '${article.author}  •  ${_timeAgo(article.publishedAt)}',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.textTertiary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () =>
                            articlesProvider.toggleBookmark(article.id),
                        child: Icon(
                          isBookmarked
                              ? Icons.bookmark
                              : Icons.bookmark_border,
                          size: 18,
                          color: isBookmarked
                              ? AppColors.plOrange
                              : AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.share_outlined,
                        size: 16,
                        color: AppColors.textTertiary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            // Thumbnail
            Hero(
              tag: 'article-image-${article.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CachedNetworkImage(
                  imageUrl: article.imageUrl,
                  width: 105,
                  height: 105,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    width: 105,
                    height: 105,
                    color: AppColors.shimmerBase,
                  ),
                  errorWidget: (_, __, ___) => Container(
                    width: 105,
                    height: 105,
                    color: AppColors.shimmerBase,
                    child: const Icon(Icons.image, color: AppColors.textTertiary),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
