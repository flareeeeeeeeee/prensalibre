import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../utils/constants.dart';
import '../../providers/auth_provider.dart';
import '../../providers/paywall_provider.dart';
import '../../data/demo_categories.dart';
import 'feed_screen.dart';
import '../search_screen.dart';
import '../guatevision/guatevision_screen.dart';
import '../profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  final _screens = const [
    FeedScreen(),
    SearchScreen(),
    GuateVisionScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      // drawer hidden for now — using bottom nav only
      // drawer: _AppDrawer(
      //   onNavigate: (index) {
      //     setState(() => _currentIndex = index);
      //     Navigator.pop(context);
      //   },
      // ),
      appBar: _currentIndex == 0
          ? PreferredSize(
              preferredSize: const Size.fromHeight(56),
              child: Column(
                children: [
                  Container(height: 3, color: AppColors.plDark),
                  Expanded(
                    child: AppBar(
                      backgroundColor: Colors.white,
                      surfaceTintColor: Colors.white,
                      elevation: 0,
                      scrolledUnderElevation: 0,
                      centerTitle: true,
                      title: CachedNetworkImage(
                        imageUrl: AppConstants.plLogoUrl,
                        height: 28,
                        fit: BoxFit.contain,
                        placeholder: (_, __) => Text(
                          'PRENSA LIBRE',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: AppColors.plDark,
                          ),
                        ),
                        errorWidget: (_, __, ___) => Text(
                          'PRENSA LIBRE',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: AppColors.plDark,
                          ),
                        ),
                      ),
                      leading: Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined,
                                color: AppColors.plDark),
                            onPressed: () {},
                          ),
                          Positioned(
                            right: 10,
                            top: 10,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.plAlert,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.search,
                              color: AppColors.plDark),
                          onPressed: () =>
                              setState(() => _currentIndex = 1),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          : null,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Inicio',
                  isActive: _currentIndex == 0,
                  onTap: () => setState(() => _currentIndex = 0),
                ),
                _NavItem(
                  icon: Icons.explore_outlined,
                  activeIcon: Icons.explore,
                  label: 'Explorar',
                  isActive: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                _NavItem(
                  icon: Icons.play_circle_outline,
                  activeIcon: Icons.play_circle_filled,
                  label: 'GV',
                  isActive: _currentIndex == 2,
                  onTap: () => setState(() => _currentIndex = 2),
                  useGvColor: true,
                ),
                _NavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: 'Perfil',
                  isActive: _currentIndex == 3,
                  onTap: () => setState(() => _currentIndex = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── DRAWER ─────────────────────────────────────────────────

class _AppDrawer extends StatelessWidget {
  final void Function(int index) onNavigate;

  const _AppDrawer({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final paywall = context.watch<PaywallProvider>();
    final user = auth.user;

    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Header — dark navy with logo and user info
          Container(
            width: double.infinity,
            color: AppColors.plDark,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo text (white on dark bg)
                    Text(
                      'PRENSA LIBRE',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // User info
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white.withOpacity(0.15),
                          child: Text(
                            user?.name.isNotEmpty == true
                                ? user!.name[0].toUpperCase()
                                : 'U',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user?.name ?? 'Invitado',
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                paywall.bypassed
                                    ? 'Suscriptor Premium'
                                    : 'Plan Gratuito',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Menu items
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  // Navigation
                  _DrawerSection(title: 'NAVEGACION'),
                  _DrawerItem(
                    icon: Icons.home_outlined,
                    label: 'Inicio',
                    onTap: () => onNavigate(0),
                  ),
                  _DrawerItem(
                    icon: Icons.explore_outlined,
                    label: 'Explorar',
                    onTap: () => onNavigate(1),
                  ),
                  _DrawerItem(
                    icon: Icons.play_circle_outline,
                    label: 'Guate Vision',
                    color: AppColors.gvTeal,
                    onTap: () => onNavigate(2),
                  ),
                  _DrawerItem(
                    icon: Icons.person_outline,
                    label: 'Mi Perfil',
                    onTap: () => onNavigate(3),
                  ),

                  const Divider(height: 24),

                  // Secciones
                  _DrawerSection(title: 'SECCIONES'),
                  ...demoCategories.take(8).map((cat) => _DrawerItem(
                    icon: cat.icon,
                    label: cat.name,
                    onTap: () {
                      Navigator.pop(context);
                      onNavigate(1); // Go to Explorar
                    },
                  )),

                  const Divider(height: 24),

                  // Herramientas
                  _DrawerSection(title: 'HERRAMIENTAS'),
                  _DrawerItem(
                    icon: Icons.bookmark_outline,
                    label: 'Guardados',
                    onTap: () {
                      Navigator.pop(context);
                      onNavigate(3); // Go to Profile
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.text_fields,
                    label: 'Tamano de texto',
                    onTap: () {
                      Navigator.pop(context);
                      onNavigate(3);
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.notifications_outlined,
                    label: 'Notificaciones',
                    onTap: () {
                      Navigator.pop(context);
                      onNavigate(3);
                    },
                  ),

                  if (!paywall.bypassed) ...[
                    const Divider(height: 24),
                    // Subscribe CTA
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.plDark.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: AppColors.plDark.withOpacity(0.1)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Suscribete a Premium',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.plDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Noticias ilimitadas desde Q15/mes',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.of(context)
                                      .pushNamed('/paywall');
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.plDark,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10),
                                ),
                                child: Text(
                                  'Ver planes',
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Logout
                  if (auth.isLoggedIn)
                    _DrawerItem(
                      icon: Icons.logout,
                      label: 'Cerrar sesion',
                      color: AppColors.plAlert,
                      onTap: () {
                        Navigator.pop(context);
                        auth.logout();
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            '/welcome', (_) => false);
                      },
                    ),

                  const SizedBox(height: 24),

                  // Footer
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Prensa Libre v1.0.0\n© 2026 Prensa Libre',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerSection extends StatelessWidget {
  final String title;
  const _DrawerSection({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.textTertiary,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.plDark;
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(vertical: -2),
      leading: Icon(icon, size: 20, color: c),
      title: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: c,
        ),
      ),
      onTap: onTap,
    );
  }
}

// ─── NAV ITEM ───────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final bool useGvColor;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.useGvColor = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? (useGvColor ? AppColors.gvTeal : AppColors.plDark)
        : AppColors.textTertiary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? color.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isActive ? activeIcon : icon, color: color, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
