import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../utils/constants.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late AnimationController _pulseController;
  late Animation<double> _logoFade;
  late Animation<double> _contentFade;
  late Animation<Offset> _contentSlide;
  late Animation<double> _buttonsFade;
  late Animation<Offset> _buttonsSlide;
  late Animation<double> _pulse;
  bool _isReady = false;
  bool _didPreload = false;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );

    _logoFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0, 0.35, curve: Curves.easeOut),
      ),
    );

    _contentFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.25, 0.6, curve: Curves.easeOut),
      ),
    );
    _contentSlide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.25, 0.6, curve: Curves.easeOutCubic),
    ));

    _buttonsFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.55, 1, curve: Curves.easeOut),
      ),
    );
    _buttonsSlide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.55, 1, curve: Curves.easeOutCubic),
    ));

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didPreload) {
      _didPreload = true;
      _preloadAssets();
    }
  }

  Future<void> _preloadAssets() async {
    await Future.wait([
      precacheImage(
        CachedNetworkImageProvider(AppConstants.plLogoUrl),
        context,
      ).catchError((_) {}),
      Future.delayed(const Duration(milliseconds: 300)),
    ]);
    if (mounted) {
      setState(() => _isReady = true);
      _entranceController.forward();
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Loading state
    if (!_isReady) {
      return Scaffold(
        body: Container(
          color: Colors.white,
          child: Column(
            children: [
              Container(height: 4, color: AppColors.plDark),
              const Expanded(
                child: Center(
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: AppColors.plDark,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Dark navy top accent bar
            Container(height: 4, color: AppColors.plDark),

            // Main content
            Expanded(
              child: SafeArea(
                top: false,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        const SizedBox(height: 48),

                        // Logo
                        AnimatedBuilder(
                          animation: _entranceController,
                          builder: (context, child) => Opacity(
                            opacity: _logoFade.value,
                            child: child,
                          ),
                          child: CachedNetworkImage(
                            imageUrl: AppConstants.plLogoUrl,
                            width: 220,
                            fit: BoxFit.contain,
                            placeholder: (_, __) => const SizedBox(
                              width: 220,
                              height: 50,
                            ),
                            errorWidget: (_, __, ___) => Text(
                              'PRENSA LIBRE',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: AppColors.plDark,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Divider accent — navy blue
                        AnimatedBuilder(
                          animation: _entranceController,
                          builder: (context, child) => Opacity(
                            opacity: _contentFade.value,
                            child: child,
                          ),
                          child: Container(
                            width: 40,
                            height: 3,
                            decoration: BoxDecoration(
                              color: AppColors.plDark,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Headline + subtitle
                        AnimatedBuilder(
                          animation: _entranceController,
                          builder: (context, child) => SlideTransition(
                            position: _contentSlide,
                            child: Opacity(
                              opacity: _contentFade.value,
                              child: child,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Tu nueva forma\nde estar informado',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.merriweather(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.plDark,
                                  height: 1.25,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Noticias, analisis y video — todo en un solo lugar',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  color: AppColors.textSecondary,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 36),

                        // Feature cards — all navy themed
                        AnimatedBuilder(
                          animation: _entranceController,
                          builder: (context, child) => SlideTransition(
                            position: _contentSlide,
                            child: Opacity(
                              opacity: _contentFade.value,
                              child: child,
                            ),
                          ),
                          child: Column(
                            children: [
                              _FeatureCard(
                                icon: Icons.newspaper,
                                iconColor: AppColors.plDark,
                                title: 'Noticias en tiempo real',
                                subtitle:
                                    'Cobertura completa de Guatemala y el mundo',
                              ),
                              const SizedBox(height: 10),
                              _FeatureCard(
                                icon: Icons.play_circle_filled,
                                iconColor: AppColors.gvTeal,
                                title: 'Guate Vision integrado',
                                subtitle: 'Videos, en vivo y entretenimiento',
                              ),
                              const SizedBox(height: 10),
                              _FeatureCard(
                                icon: Icons.tune,
                                iconColor: AppColors.plDark,
                                title: 'Feed personalizado',
                                subtitle:
                                    'Contenido adaptado a tus intereses',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Buttons
                        AnimatedBuilder(
                          animation: _entranceController,
                          builder: (context, child) => SlideTransition(
                            position: _buttonsSlide,
                            child: Opacity(
                              opacity: _buttonsFade.value,
                              child: child,
                            ),
                          ),
                          child: Column(
                            children: [
                              // CTA with subtle glow — navy blue
                              AnimatedBuilder(
                                animation: _pulseController,
                                builder: (context, child) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.plDark
                                              .withOpacity(
                                                  0.2 * _pulse.value),
                                          blurRadius: 16,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                    ),
                                    child: child,
                                  );
                                },
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 54,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context)
                                          .pushNamed('/register');
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.plDark,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(14),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Crear Cuenta Gratis',
                                          style: GoogleFonts.inter(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        const Icon(Icons.arrow_forward,
                                            size: 20),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 54,
                                child: OutlinedButton(
                                  onPressed: () {
                                    context
                                        .read<AuthProvider>()
                                        .loginAsGuest();
                                    Navigator.of(context)
                                        .pushReplacementNamed('/home');
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.plDark,
                                    side: const BorderSide(
                                        color: AppColors.divider),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: Text(
                                    'Explorar sin cuenta',
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Footer text
                        AnimatedBuilder(
                          animation: _entranceController,
                          builder: (context, child) => Opacity(
                            opacity: _buttonsFade.value,
                            child: child,
                          ),
                          child: Text(
                            'Ningun medio en Guatemala tiene app nativa.\nPrensaLibre es el primero.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: AppColors.textTertiary,
                              height: 1.4,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Voucher zigzag cut effect at bottom
            AnimatedBuilder(
              animation: _entranceController,
              builder: (context, child) => Opacity(
                opacity: _buttonsFade.value,
                child: child,
              ),
              child: const _VoucherCutEdge(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Zigzag "voucher cut" effect — a decorative scalloped edge
class _VoucherCutEdge extends StatelessWidget {
  const _VoucherCutEdge();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Zigzag cut line
        SizedBox(
          width: double.infinity,
          height: 16,
          child: CustomPaint(
            painter: _ZigzagPainter(
              color: AppColors.plDark,
            ),
          ),
        ),
        // Navy strip below the cut
        Container(
          width: double.infinity,
          color: AppColors.plDark,
          padding: const EdgeInsets.only(top: 4, bottom: 12),
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.content_cut, size: 13, color: Colors.white.withOpacity(0.4)),
                const SizedBox(width: 8),
                Text(
                  'PRENSA LIBRE  •  APP EXCLUSIVA',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white.withOpacity(0.5),
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Custom painter that draws a zigzag / scalloped edge
class _ZigzagPainter extends CustomPainter {
  final Color color;

  _ZigzagPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    const toothWidth = 12.0;
    const toothHeight = 8.0;
    final count = (size.width / toothWidth).ceil();

    // Start from bottom-left
    path.moveTo(0, size.height);
    path.lineTo(size.width, size.height);

    // Draw zigzag from right to left along the top
    for (int i = count; i >= 0; i--) {
      final x = i * toothWidth;
      // Peak (top of triangle)
      path.lineTo(x + toothWidth / 2, size.height - toothHeight);
      // Valley (bottom of triangle)
      path.lineTo(x.toDouble(), size.height);
    }

    path.close();
    canvas.drawPath(path, paint);

    // Draw the dashed line across the middle of the zigzag for "cut here" feel
    final dashPaint = Paint()
      ..color = color.withOpacity(0.15)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const dashWidth = 4.0;
    const dashSpace = 4.0;
    double startX = 0;
    final y = size.height - toothHeight / 2;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, y),
        Offset(startX + dashWidth, y),
        dashPaint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _FeatureCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.plDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
