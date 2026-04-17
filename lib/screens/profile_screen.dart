import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/paywall_provider.dart';
import '../providers/articles_provider.dart';
import '../providers/preferences_provider.dart';
import '../data/demo_categories.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final paywall = context.watch<PaywallProvider>();
    final articles = context.watch<ArticlesProvider>();
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mi Perfil',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.plDark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Avatar and name
            CircleAvatar(
              radius: 44,
              backgroundColor: AppColors.plDark.withOpacity(0.08),
              child: Text(
                user?.name.isNotEmpty == true
                    ? user!.name[0].toUpperCase()
                    : 'U',
                style: GoogleFonts.merriweather(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: AppColors.plDark,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user?.name ?? 'Invitado',
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            if (user?.email.isNotEmpty == true) ...[
              const SizedBox(height: 4),
              Text(
                user!.email,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: 4),
            Text(
              'Miembro desde marzo 2026',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 24),

            // Stats
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatItem(
                    value: '${paywall.articlesRead}',
                    label: 'Leidos',
                    icon: Icons.article_outlined,
                  ),
                  Container(width: 1, height: 40, color: AppColors.divider),
                  _StatItem(
                    value: '${articles.bookmarkedIds.length}',
                    label: 'Guardados',
                    icon: Icons.bookmark_border,
                  ),
                  Container(width: 1, height: 40, color: AppColors.divider),
                  _StatItem(
                    value: paywall.bypassed ? 'Premium' : 'Gratis',
                    label: 'Plan',
                    icon: Icons.star_border,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Subscription card
            if (!paywall.bypassed)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.plDark,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Suscribete a Premium',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Acceso ilimitado a noticias, sin publicidad y contenido exclusivo.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed('/paywall'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.plDark,
                      ),
                      child: const Text('Ver planes'),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // Settings list
            _SettingsTile(
              icon: Icons.notifications_outlined,
              title: 'Notificaciones',
              onTap: () => _showNotificationsDialog(context),
            ),
            _SettingsTile(
              icon: Icons.tune,
              title: 'Mis intereses',
              subtitle: _getInterestsSummary(context),
              onTap: () => _showInterestsDialog(context),
            ),
            _SettingsTile(
              icon: Icons.text_fields,
              title: 'Tamano de texto',
              subtitle: _getFontSizeLabel(context),
              onTap: () => _showFontSizeDialog(context),
            ),
            _SettingsTile(
              icon: Icons.history,
              title: 'Historial de lectura',
              subtitle: '${paywall.articlesRead} articulos leidos',
              onTap: () => _showReadingHistoryDialog(context),
            ),
            _SettingsTile(
              icon: Icons.bookmark_outline,
              title: 'Articulos guardados',
              subtitle: '${articles.bookmarkedIds.length} guardados',
              onTap: () => _showBookmarksDialog(context, articles),
            ),
            _SettingsTile(
              icon: Icons.help_outline,
              title: 'Ayuda',
              onTap: () => _showHelpDialog(context),
            ),
            _SettingsTile(
              icon: Icons.info_outline,
              title: 'Acerca de',
              subtitle: 'Prensa Libre v1.0.0 — Demo',
              onTap: () => _showAboutDialog(context),
            ),
            const SizedBox(height: 16),
            if (auth.isLoggedIn)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    auth.logout();
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil('/welcome', (_) => false);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.plAlert,
                    side: const BorderSide(color: AppColors.plAlert),
                  ),
                  child: const Text('Cerrar Sesion'),
                ),
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  String _getInterestsSummary(BuildContext context) {
    final prefs = context.watch<PreferencesProvider>();
    if (prefs.selectedCategories.isEmpty) return 'Sin configurar';
    final names = prefs.selectedCategories.map((id) {
      final cat = demoCategories.where((c) => c.id == id);
      return cat.isNotEmpty ? cat.first.name : id;
    }).take(3).join(', ');
    final extra = prefs.selectedCategories.length > 3
        ? ' +${prefs.selectedCategories.length - 3}'
        : '';
    return '$names$extra';
  }

  String _getFontSizeLabel(BuildContext context) {
    final prefs = context.watch<PreferencesProvider>();
    if (prefs.fontSize <= 14) return 'Pequeno';
    if (prefs.fontSize <= 18) return 'Normal';
    if (prefs.fontSize <= 22) return 'Grande';
    return 'Extra grande';
  }

  void _showNotificationsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => _NotificationsDialog(),
    );
  }

  void _showInterestsDialog(BuildContext context) {
    Navigator.of(context).pushNamed('/interests');
  }

  void _showFontSizeDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _FontSizeSheet(),
    );
  }

  void _showReadingHistoryDialog(BuildContext context) {
    final paywall = context.read<PaywallProvider>();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Historial de lectura',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.plDark,
              ),
            ),
            const SizedBox(height: 16),
            _HistoryRow(label: 'Articulos leidos', value: '${paywall.articlesRead}'),
            _HistoryRow(label: 'Limite gratuito', value: '${paywall.articlesRead}/5'),
            _HistoryRow(label: 'Sesiones esta semana', value: '3'),
            _HistoryRow(label: 'Tiempo promedio', value: '4.2 min'),
            _HistoryRow(label: 'Categoria favorita', value: 'Nacionales'),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  paywall.reset();
                  Navigator.pop(ctx);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.plDark,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Reiniciar contador'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showBookmarksDialog(BuildContext context, ArticlesProvider articles) {
    final bookmarked = articles.articles
        .where((a) => articles.isBookmarked(a.id))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.3,
        expand: false,
        builder: (ctx, scrollController) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Articulos guardados',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.plDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${bookmarked.length} articulos',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: bookmarked.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bookmark_outline,
                                size: 48, color: AppColors.textTertiary),
                            const SizedBox(height: 12),
                            Text(
                              'No has guardado articulos aun',
                              style: GoogleFonts.inter(
                                  color: AppColors.textSecondary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Toca el icono de bookmark en cualquier articulo',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.textTertiary,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        itemCount: bookmarked.length,
                        itemBuilder: (ctx, index) {
                          final article = bookmarked[index];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              article.title,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.plDark,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              article.author,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.textTertiary,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.bookmark,
                                  color: AppColors.plDark, size: 20),
                              onPressed: () {
                                articles.toggleBookmark(article.id);
                                if (articles.bookmarkedIds.isEmpty) {
                                  Navigator.pop(ctx);
                                }
                              },
                            ),
                            onTap: () {
                              Navigator.pop(ctx);
                              Navigator.of(context).pushNamed(
                                  '/article', arguments: article.id);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Centro de ayuda',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: AppColors.plDark,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _HelpItem(icon: Icons.email_outlined, text: 'soporte@prensalibre.com'),
            _HelpItem(icon: Icons.phone_outlined, text: '+502 2412-5000'),
            _HelpItem(icon: Icons.language, text: 'prensalibre.com/ayuda'),
            _HelpItem(icon: Icons.chat_outlined, text: 'Chat en vivo (9am - 6pm)'),
            const SizedBox(height: 12),
            Text(
              'Horario de atencion:\nLunes a Viernes 8:00 - 18:00\nSabados 9:00 - 13:00',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.textTertiary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cerrar', style: TextStyle(color: AppColors.plDark)),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Text(
              'PRENSA LIBRE',
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: AppColors.plDark,
              ),
            ),
            const SizedBox(height: 4),
            Container(width: 30, height: 2, color: AppColors.plDark),
            const SizedBox(height: 12),
            Text(
              'Version 1.0.0 (Demo)',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'La primera app nativa de noticias en Guatemala. '
              'Prensa Libre lleva mas de 70 anos informando al pais.',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Text(
              'Desarrollado con Flutter\n© 2026 Prensa Libre',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cerrar', style: TextStyle(color: AppColors.plDark)),
          ),
        ],
      ),
    );
  }
}

class _NotificationsDialog extends StatefulWidget {
  @override
  State<_NotificationsDialog> createState() => _NotificationsDialogState();
}

class _NotificationsDialogState extends State<_NotificationsDialog> {
  bool _breakingNews = true;
  bool _dailyDigest = true;
  bool _sports = false;
  bool _guateVision = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Notificaciones',
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w700,
          color: AppColors.plDark,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _NotifSwitch(
            title: 'Ultima hora',
            subtitle: 'Noticias de ultimo momento',
            value: _breakingNews,
            onChanged: (v) => setState(() => _breakingNews = v),
          ),
          _NotifSwitch(
            title: 'Resumen diario',
            subtitle: 'Lo mas importante del dia a las 7am',
            value: _dailyDigest,
            onChanged: (v) => setState(() => _dailyDigest = v),
          ),
          _NotifSwitch(
            title: 'Deportes',
            subtitle: 'Resultados y noticias deportivas',
            value: _sports,
            onChanged: (v) => setState(() => _sports = v),
          ),
          _NotifSwitch(
            title: 'Guate Vision',
            subtitle: 'Nuevos videos y transmisiones en vivo',
            value: _guateVision,
            onChanged: (v) => setState(() => _guateVision = v),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Guardar', style: TextStyle(color: AppColors.plDark)),
        ),
      ],
    );
  }
}

class _NotifSwitch extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _NotifSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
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
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.plDark,
          ),
        ],
      ),
    );
  }
}

class _FontSizeSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<PreferencesProvider>();

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Tamano de texto',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.plDark,
            ),
          ),
          const SizedBox(height: 24),
          // Preview
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Guatemala registra record en exportaciones agricolas en 2026',
              style: GoogleFonts.merriweather(
                fontSize: prefs.fontSize,
                fontWeight: FontWeight.w700,
                color: AppColors.plDark,
                height: 1.3,
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _FontSizeButton(
                icon: Icons.text_decrease,
                onTap: prefs.decreaseFontSize,
                enabled: prefs.fontSize > 12,
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.plDark.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${prefs.fontSize.toInt()}px',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.plDark,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              _FontSizeButton(
                icon: Icons.text_increase,
                onTap: prefs.increaseFontSize,
                enabled: prefs.fontSize < 24,
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: prefs.resetFontSize,
            child: Text(
              'Restablecer',
              style: GoogleFonts.inter(color: AppColors.textTertiary),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _FontSizeButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  const _FontSizeButton({
    required this.icon,
    required this.onTap,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: enabled ? AppColors.plDark : AppColors.divider,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final String label;
  final String value;

  const _HistoryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.plDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HelpItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.plDark),
          const SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.plDark, size: 22),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: AppColors.textTertiary,
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.textSecondary),
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.textTertiary,
                ),
              )
            : null,
        trailing:
            const Icon(Icons.chevron_right, color: AppColors.textTertiary),
        onTap: onTap,
      ),
    );
  }
}
