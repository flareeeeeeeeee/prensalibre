import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class DemoBypassButton extends StatelessWidget {
  final VoidCallback onPressed;

  const DemoBypassButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        '[DEMO] Continuar sin suscripción',
        style: GoogleFonts.inter(
          fontSize: 12,
          color: AppColors.textTertiary,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
