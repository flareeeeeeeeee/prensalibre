import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/paywall_provider.dart';
import '../../widgets/demo_bypass_button.dart';

class PaywallModal extends StatelessWidget {
  const PaywallModal({super.key});

  @override
  Widget build(BuildContext context) {
    final paywall = context.watch<PaywallProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(height: 8),
              // Lock icon
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.plOrange.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline,
                  size: 36,
                  color: AppColors.plOrange,
                ),
              ),
              const SizedBox(height: 20),
              // Counter
              Text(
                'Has leído ${paywall.articlesRead} de ${paywall.freeLimit} artículos gratuitos este mes',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Headline
              Text(
                'Suscríbete para\nseguir informado',
                style: GoogleFonts.merriweather(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.plDark,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Accede a contenido ilimitado de Prensa Libre y Guate Visión',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Plans
              _PlanCard(
                title: 'Básico',
                price: 'Q15',
                period: '/mes',
                features: ['Acceso ilimitado a noticias'],
                isRecommended: false,
              ),
              const SizedBox(height: 12),
              _PlanCard(
                title: 'Premium',
                price: 'Q30',
                period: '/mes',
                features: [
                  'Acceso ilimitado a noticias',
                  'Sin publicidad',
                  'Contenido exclusivo',
                ],
                isRecommended: true,
              ),
              const SizedBox(height: 12),
              _PlanCard(
                title: 'Familia',
                price: 'Q50',
                period: '/mes',
                features: [
                  'Todo lo de Premium',
                  'Hasta 5 cuentas',
                  'Edición impresa digital',
                ],
                isRecommended: false,
              ),

              const SizedBox(height: 24),

              // Subscribe button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    paywall.bypassPaywall();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Suscribirme ahora'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {},
                child: Text(
                  '¿Ya eres suscriptor? Inicia sesión',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: AppColors.plOrange,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Demo bypass
              DemoBypassButton(
                onPressed: () {
                  paywall.bypassPaywall();
                  Navigator.of(context).pop();
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final List<String> features;
  final bool isRecommended;

  const _PlanCard({
    required this.title,
    required this.price,
    required this.period,
    required this.features,
    required this.isRecommended,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isRecommended ? AppColors.plOrange.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isRecommended ? AppColors.plOrange : AppColors.divider,
          width: isRecommended ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              if (isRecommended)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.plOrange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'RECOMENDADO',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                price,
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.plOrange,
                ),
              ),
              Text(
                period,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle,
                        size: 16, color: AppColors.plOrange),
                    const SizedBox(width: 8),
                    Text(
                      f,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
