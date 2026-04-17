import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../providers/articles_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/paywall_provider.dart';
import '../../widgets/breaking_news_banner.dart';
import '../../widgets/shimmer_loading.dart';
import 'feed_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _tabs = [
    'Para Ti',
    'Guatemala',
    'Deportes',
    'Internacional',
    'Economía',
    'Opinión',
    'Vida',
  ];

  final _tabCategoryMap = {
    'Guatemala': 'nacionales',
    'Deportes': 'deportes',
    'Internacional': 'internacional',
    'Economía': 'economia',
    'Opinión': 'opinion',
    'Vida': 'cultura',
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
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

  @override
  Widget build(BuildContext context) {
    final articlesProvider = context.watch<ArticlesProvider>();
    final authProvider = context.watch<AuthProvider>();
    final now = DateTime.now();
    final dateStr = DateFormat("EEEE d 'de' MMMM 'de' yyyy", 'es').format(now);

    return Column(
      children: [
        // Breaking news banner
        Builder(
          builder: (context) {
            final breaking =
                articlesProvider.articles.where((a) => a.isBreaking);
            if (breaking.isEmpty) return const SizedBox.shrink();
            final article = breaking.first;
            return BreakingNewsBanner(
              title: article.title,
              onTap: () => _openArticle(context, article.id),
            );
          },
        ),

        // "TEMAS DE HOY" ticker (like real PL website)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: const Color(0xFFF8F8F8),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.plDark,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  'TEMAS DE HOY',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Icon(Icons.chevron_right,
                  size: 14, color: AppColors.plOrange),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  '${_capitalize(dateStr)}  •  Últimas noticias  •  Eliminatorias mundialistas',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),

        // Subscriber badge + tab bar
        Container(
          color: Colors.white,
          child: Column(
            children: [
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  labelColor: AppColors.plDark,
                  unselectedLabelColor: AppColors.textTertiary,
                  indicatorColor: AppColors.plDark,
                  indicatorWeight: 3,
                  indicatorSize: TabBarIndicatorSize.label,
                  dividerColor: AppColors.divider,
                  labelStyle: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  tabAlignment: TabAlignment.start,
                  labelPadding:
                      const EdgeInsets.symmetric(horizontal: 14),
                  tabs: _tabs.map((t) {
                    if (t == 'Para Ti') {
                      return Tab(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.plOrange,
                                    Color(0xFFFF8A3D),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Icon(Icons.bolt,
                                  size: 12, color: Colors.white),
                            ),
                            const SizedBox(width: 6),
                            const Text('Para Ti'),
                          ],
                        ),
                      );
                    }
                    return Tab(text: t);
                  }).toList(),
                ),
              ),
            ],
          ),
        ),

        // Feed content
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: _tabs.map((tab) {
              return _buildFeedList(
                context,
                articlesProvider,
                authProvider,
                tab,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }

  Widget _buildFeedList(
    BuildContext context,
    ArticlesProvider articlesProvider,
    AuthProvider authProvider,
    String tab,
  ) {
    if (articlesProvider.isLoading) {
      return const ShimmerLoading();
    }

    final articles = tab == 'Para Ti'
        ? articlesProvider.getForYou(authProvider.user?.interests ?? [])
        : articlesProvider
            .getByCategory(_tabCategoryMap[tab] ?? 'nacionales');

    if (articles.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.article_outlined,
                size: 48, color: AppColors.textTertiary),
            const SizedBox(height: 12),
            Text(
              'No hay artículos en esta categoría',
              style: GoogleFonts.inter(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.plOrange,
      onRefresh: () => articlesProvider.refresh(),
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 4, bottom: 80),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          // First article is featured (larger)
          if (index == 0 && tab == 'Para Ti') {
            return _FeaturedCard(
              article: article,
              onTap: () => _openArticle(context, article.id),
            );
          }
          return FeedCard(
            article: article,
            onTap: () => _openArticle(context, article.id),
          );
        },
      ),
    );
  }
}

/// Large featured article card for the first item
class _FeaturedCard extends StatelessWidget {
  final dynamic article;
  final VoidCallback onTap;

  const _FeaturedCard({required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Large image
            Hero(
              tag: 'article-image-${article.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  article.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: AppColors.shimmerBase,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Category label (like PL website: orange text uppercase)
            Text(
              article.categoryId.toString().toUpperCase(),
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.plOrange,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            // Big title
            Text(
              article.title,
              style: GoogleFonts.merriweather(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.plDark,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              article.excerpt,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            // Author
            Text(
              article.author,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.plOrange,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
