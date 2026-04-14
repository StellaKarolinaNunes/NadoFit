import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';

class IntroSection extends StatelessWidget {
  const IntroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.asset(
            'assets/imagens/fundo.jpg',
            fit: BoxFit.cover,
            alignment: Alignment(
              isMobile
                  ? 0
                  : -0.8, // Push girl further to the right by showing more of the left side
              isMobile ? -0.2 : -0.6,
            ),
          ).animate().fadeIn(duration: 800.ms),
        ),
        // Overlay Content
        Container(
          alignment: isMobile ? Alignment.center : Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(
              left: isMobile ? 30 : 80,
              right: isMobile ? 30 : 350, // More buffer to ensure text doesn't hit the girl
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
                Text(
                  'Escola de natação',
                  textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  style: AppTheme.h1Style(context).copyWith(
                    fontSize: isMobile ? 42 : 72, // Bigger for impact
                    fontWeight: FontWeight.w900,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 800.ms, delay: 200.ms)
                    .slideX(begin: -0.2, end: 0),
                const SizedBox(height: 20),
                Text(
                  'O melhor treinamento aquático da região.',
                  textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.7),
                    fontSize: isMobile ? 18 : 24,
                    fontWeight: FontWeight.w500,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 800.ms, delay: 400.ms),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
