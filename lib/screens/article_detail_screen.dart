import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import '../models/article.dart';
import '../theme/app_theme.dart';
import '../data/demo_categories.dart';
import '../providers/articles_provider.dart';
import '../providers/preferences_provider.dart';
import '../widgets/category_chip.dart';

class ArticleDetailScreen extends StatefulWidget {
  const ArticleDetailScreen({super.key});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  double _dragOffset = 0;
  bool _isDragging = false;
  static const _dismissThreshold = 120.0;

  void _onHorizontalDragStart(DragStartDetails details) {
    _isDragging = true;
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (!_isDragging) return;
    final newOffset = _dragOffset + details.delta.dx;
    if (newOffset >= 0) {
      setState(() => _dragOffset = newOffset);
    }
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    _isDragging = false;
    if (_dragOffset > _dismissThreshold ||
        (details.primaryVelocity != null && details.primaryVelocity! > 800)) {
      setState(() => _dragOffset = MediaQuery.of(context).size.width);
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) Navigator.of(context).pop();
      });
    } else {
      setState(() => _dragOffset = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final articleId = ModalRoute.of(context)!.settings.arguments as String;
    final articlesProvider = context.watch<ArticlesProvider>();
    final prefsProvider = context.watch<PreferencesProvider>();
    final article = articlesProvider.getById(articleId);

    if (article == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Artículo no encontrado')),
      );
    }

    final category = demoCategories.firstWhere(
      (c) => c.id == article.categoryId,
      orElse: () => demoCategories.first,
    );
    final isBookmarked = articlesProvider.isBookmarked(article.id);
    final relatedArticles = articlesProvider.getRelated(article);
    final progress = (_dragOffset / _dismissThreshold).clamp(0.0, 1.0);

    return Stack(
      children: [
        // Background hint when swiping
        if (_dragOffset > 0)
          Container(
            color: AppColors.background,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 32),
            child: Opacity(
              opacity: progress,
              child: Row(
                children: [
                  Icon(Icons.arrow_back,
                      color: AppColors.textTertiary.withOpacity(progress),
                      size: 28),
                  const SizedBox(width: 12),
                  Text(
                    'Volver',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textTertiary.withOpacity(progress),
                    ),
                  ),
                ],
              ),
            ),
          ),
        // Main content — slides right on drag
        AnimatedContainer(
          duration:
              _isDragging ? Duration.zero : const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(_dragOffset, 0, 0),
          child: GestureDetector(
            onHorizontalDragStart: _onHorizontalDragStart,
            onHorizontalDragUpdate: _onHorizontalDragUpdate,
            onHorizontalDragEnd: _onHorizontalDragEnd,
            child: Scaffold(
              body: CustomScrollView(
                slivers: [
                  // Hero image AppBar
                  SliverAppBar(
                    expandedHeight: 260,
                    pinned: true,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.white,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Hero(
                        tag: 'article-image-${article.id}',
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              imageUrl: article.imageUrl,
                              fit: BoxFit.cover,
                            ),
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black54,
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    leading: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    actions: [
                      Container(
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Icon(
                            isBookmarked
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                          ),
                          onPressed: () =>
                              articlesProvider.toggleBookmark(article.id),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                            right: 8, top: 8, bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.share_outlined),
                          onPressed: () {
                            Share.share(
                              '${article.title}\n\nLee más en Prensa Libre',
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  // Content
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CategoryChip(
                              label: category.name, color: category.color),
                          const SizedBox(height: 16),
                          // Title — selectable
                          SelectableText(
                            article.title,
                            style: GoogleFonts.merriweather(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Author row
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundImage: CachedNetworkImageProvider(
                                    article.authorAvatarUrl),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    article.author,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    '${DateFormat('d MMMM yyyy', 'es').format(article.publishedAt)}  •  ${article.readTimeMinutes} min de lectura',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: AppColors.textTertiary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Font size controls
                          Row(
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.text_decrease, size: 20),
                                onPressed: () =>
                                    prefsProvider.decreaseFontSize(),
                                color: AppColors.textTertiary,
                              ),
                              Text(
                                'A',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: AppColors.textTertiary,
                                ),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.text_increase, size: 20),
                                onPressed: () =>
                                    prefsProvider.increaseFontSize(),
                                color: AppColors.textTertiary,
                              ),
                            ],
                          ),
                          const Divider(),
                          const SizedBox(height: 16),
                          // Body — selectable with share option
                          SelectableText(
                            article.body,
                            style: GoogleFonts.merriweather(
                              fontSize: prefsProvider.fontSize,
                              color: AppColors.textPrimary,
                              height: 1.8,
                            ),
                            contextMenuBuilder:
                                (context, editableTextState) {
                              return AdaptiveTextSelectionToolbar.buttonItems(
                                anchors:
                                    editableTextState.contextMenuAnchors,
                                buttonItems: [
                                  ...editableTextState
                                      .contextMenuButtonItems,
                                  ContextMenuButtonItem(
                                    label: 'Compartir',
                                    onPressed: () {
                                      final sel = editableTextState
                                          .textEditingValue.selection;
                                      final text = editableTextState
                                          .textEditingValue.text;
                                      if (sel.isValid && !sel.isCollapsed) {
                                        final selected = text.substring(
                                            sel.start, sel.end);
                                        Share.share(
                                          '"$selected"\n\n— ${article.title}\nPrensaLibre.com',
                                        );
                                      }
                                      editableTextState.hideToolbar();
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 32),
                          // Related articles
                          if (relatedArticles.isNotEmpty) ...[
                            const Divider(),
                            const SizedBox(height: 16),
                            Text(
                              'Artículos relacionados',
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 200,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: relatedArticles.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 12),
                                itemBuilder: (context, index) {
                                  final related = relatedArticles[index];
                                  return _RelatedCard(
                                    article: related,
                                    onTap: () {
                                      Navigator.of(context)
                                          .pushReplacementNamed(
                                        '/article',
                                        arguments: related.id,
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RelatedCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const _RelatedCard({required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: article.imageUrl,
                height: 110,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              article.title,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
