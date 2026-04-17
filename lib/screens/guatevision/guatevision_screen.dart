import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../data/demo_videos.dart';
import '../../utils/constants.dart';
import 'video_card.dart';

class GuateVisionScreen extends StatefulWidget {
  const GuateVisionScreen({super.key});

  @override
  State<GuateVisionScreen> createState() => _GuateVisionScreenState();
}

class _GuateVisionScreenState extends State<GuateVisionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _tabs = ['NOTICIAS', 'ESPECTACULOS', 'GTV PLAY', 'EN VIVO'];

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

  void _showVideoPlaceholder(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.play_circle_outline,
                size: 64, color: AppColors.gvTeal),
            const SizedBox(height: 16),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Reproduccion disponible en la version completa',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final liveVideos = demoVideos.where((v) => v.isLive).toList();
    final regularVideos = demoVideos.where((v) => !v.isLive).toList();
    final now = DateTime.now();
    final dateStr = DateFormat("d 'de' MMMM 'de' yyyy", 'es').format(now);
    final timeStr = DateFormat('h:mm:ss a').format(now);

    return Scaffold(
      body: Column(
        children: [
          // === DARK BLUE HEADER (like real GV site) ===
          Container(
            color: const Color(0xFF0B2A8A),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    // GV Logo
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: CachedNetworkImage(
                        imageUrl: AppConstants.gvLogoUrl,
                        height: 36,
                        fit: BoxFit.contain,
                        errorWidget: (_, __, ___) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Center(
                                child: Text(
                                  'G',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: const Color(0xFF0B2A8A),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'GUATE\nVISION',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.1,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    // City + date/time (like real site)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.location_on, size: 11,
                                color: Colors.white.withOpacity(0.8)),
                            const SizedBox(width: 3),
                            Text(
                              'CIUDAD GUATEMALA',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withOpacity(0.8),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$dateStr\n$timeStr',
                          textAlign: TextAlign.end,
                          style: GoogleFonts.inter(
                            fontSize: 9,
                            color: Colors.white.withOpacity(0.6),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // === NAVIGATION TABS (blue bar like real GV site) ===
          Container(
            color: const Color(0xFF1A3FC4),
            child: TabBar(
              controller: _tabController,
              isScrollable: false,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.6),
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              dividerColor: Colors.transparent,
              labelStyle: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
              unselectedLabelStyle: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              tabs: _tabs.map((t) {
                if (t == 'EN VIVO') {
                  return Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(t),
                      ],
                    ),
                  );
                }
                return Tab(text: t);
              }).toList(),
            ),
          ),

          // === TICKER BAR (Actualidad, like real site) ===
          Container(
            color: const Color(0xFF0B2A8A),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                Icon(Icons.fiber_manual_record, size: 10,
                    color: Colors.green.shade400),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    'Actualidad',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Pandilleros de MS vinculados en motin  |  Eclipse solar visible desde Guatemala',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: Colors.white.withOpacity(0.7),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // === CONTENT ===
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // NOTICIAS tab - main content
                _buildMainContent(context, liveVideos, regularVideos),
                // ESPECTACULOS
                _buildCategoryContent(context, regularVideos
                    .where((v) => v.categoryId == 'espectaculos').toList()),
                // GTV PLAY
                _buildCategoryContent(context, regularVideos),
                // EN VIVO
                _buildLiveContent(context, liveVideos),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, List liveVideos, List regularVideos) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === "En vivo" section header (underlined like real site) ===
          if (liveVideos.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Row(
                children: [
                  Text(
                    'En vivo',
                    style: GoogleFonts.merriweather(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.plDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(child: Divider()),
                  const SizedBox(width: 8),
                  Icon(Icons.add, size: 20, color: AppColors.textTertiary),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Live video - full width, no border radius (like real site)
            GestureDetector(
              onTap: () => _showVideoPlaceholder(context, liveVideos.first.title),
              child: Stack(
                children: [
                  CachedNetworkImage(
                    imageUrl: liveVideos.first.thumbnailUrl,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      height: 220,
                      color: AppColors.shimmerBase,
                    ),
                  ),
                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.5),
                        ],
                      ),
                    ),
                  ),
                  // Mute button (like real site)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.volume_off, color: Colors.white, size: 16),
                    ),
                  ),
                  // GV watermark top right
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'GUATE VISION',
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                          color: Colors.white.withOpacity(0.8),
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  // Play button center
                  const Positioned.fill(
                    child: Center(
                      child: Icon(Icons.play_circle_filled, size: 56, color: Colors.white),
                    ),
                  ),
                  // Title bottom
                  Positioned(
                    bottom: 14,
                    left: 14,
                    right: 14,
                    child: Text(
                      liveVideos.first.title,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // Time badge
                  Positioned(
                    bottom: 14,
                    right: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        DateFormat('HH:mm').format(DateTime.now()),
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 24),

          // === "NOTICIERO GUATEVISION" section (like real site) ===
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 6),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF0B2A8A), width: 3),
                    ),
                  ),
                  child: Text(
                    'NOTICIERO GUATEVISION',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.plDark,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Divider()),
                const SizedBox(width: 8),
                Icon(Icons.add, size: 20, color: AppColors.textTertiary),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Video cards in editorial style (like real site - 3 across on wide, 1 on mobile)
          ...regularVideos.take(3).map((video) => _EditorialVideoCard(
            video: video,
            onTap: () => _showVideoPlaceholder(context, video.title),
          )),

          const SizedBox(height: 24),

          // === "MAS VIDEOS" section ===
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 6),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF0B2A8A), width: 3),
                    ),
                  ),
                  child: Text(
                    'MAS VIDEOS',
                    style: GoogleFonts.inter(
                      fontSize: 15,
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

          const SizedBox(height: 16),

          // Grid of remaining videos
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.78,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
            ),
            itemCount: regularVideos.skip(3).length,
            itemBuilder: (context, index) {
              final video = regularVideos.skip(3).elementAt(index);
              return VideoCard(
                video: video,
                onTap: () => _showVideoPlaceholder(context, video.title),
              );
            },
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildCategoryContent(BuildContext context, List videos) {
    if (videos.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.video_library_outlined, size: 48,
                color: AppColors.textTertiary),
            const SizedBox(height: 12),
            Text(
              'No hay videos en esta categoria',
              style: GoogleFonts.inter(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 80),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return _EditorialVideoCard(
          video: video,
          onTap: () => _showVideoPlaceholder(context, video.title),
        );
      },
    );
  }

  Widget _buildLiveContent(BuildContext context, List liveVideos) {
    if (liveVideos.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.live_tv, size: 48, color: AppColors.textTertiary),
            const SizedBox(height: 12),
            Text(
              'No hay transmisiones en vivo',
              style: GoogleFonts.inter(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: liveVideos.map((video) => GestureDetector(
          onTap: () => _showVideoPlaceholder(context, video.title),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: video.thumbnailUrl,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.6),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: _LiveBadge(),
                ),
                const Positioned.fill(
                  child: Center(
                    child: Icon(Icons.play_circle_filled,
                        size: 64, color: Colors.white),
                  ),
                ),
                Positioned(
                  bottom: 14,
                  left: 14,
                  child: Text(
                    video.title,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }
}

/// Editorial video card matching real GV site style —
/// thumbnail with overlay text, date below, video title
class _EditorialVideoCard extends StatelessWidget {
  final dynamic video;
  final VoidCallback onTap;

  const _EditorialVideoCard({required this.video, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd/MM/yyyy - HH:mm').format(video.publishedAt);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail with play overlay
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: video.thumbnailUrl,
                    width: 140,
                    height: 80,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 140, height: 80, color: AppColors.shimmerBase,
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: 140, height: 80, color: AppColors.shimmerBase,
                      child: const Icon(Icons.video_library,
                          color: AppColors.textTertiary, size: 24),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Center(
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow,
                          color: Colors.white, size: 18),
                    ),
                  ),
                ),
                // Duration
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text(
                      video.duration,
                      style: GoogleFonts.inter(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date + external link icon (like real site)
                  Row(
                    children: [
                      Icon(Icons.videocam_outlined, size: 13,
                          color: AppColors.textTertiary),
                      const SizedBox(width: 4),
                      Text(
                        dateStr,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.open_in_new, size: 13,
                          color: AppColors.textTertiary),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Title with "VIDEO |" prefix (like real site)
                  Text(
                    'VIDEO | ${video.title}',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.plDark,
                      height: 1.3,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveBadge extends StatefulWidget {
  @override
  State<_LiveBadge> createState() => _LiveBadgeState();
}

class _LiveBadgeState extends State<_LiveBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.plAlert,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) => Opacity(
              opacity: 0.4 + (_controller.value * 0.6),
              child: child,
            ),
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'EN VIVO',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
