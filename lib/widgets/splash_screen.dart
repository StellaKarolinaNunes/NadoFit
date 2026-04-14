import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onFinish;
  const SplashScreen({super.key, required this.onFinish});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) widget.onFinish();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.imageLeft, // Deep blue matches app gradient start
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icon/logo-icon.svg',
              width: 120,
              height: 120,
            )
            .animate()
            .scale(
              begin: const Offset(0.5, 0.5),
              end: const Offset(1.0, 1.0),
              duration: 800.ms,
              curve: Curves.elasticOut,
            )
            .fadeIn(duration: 600.ms)
            .shimmer(delay: 1000.ms, duration: 1500.ms, color: AppColors.white.withValues(alpha: 0.24))
            .then()
            .fadeOut(delay: 500.ms, duration: 400.ms),
            
            const SizedBox(height: 30),
            
            Text(
              'NADOFIT',
              style: AppTheme.h1Style(context).copyWith(
                color: AppColors.white,
                fontSize: 32,
                letterSpacing: 4,
                fontWeight: FontWeight.w900,
              ),
            )
            .animate()
            .fadeIn(delay: 400.ms, duration: 600.ms)
            .slideY(begin: 0.5, end: 0, duration: 600.ms, curve: Curves.easeOutCubic)
            .then()
            .fadeOut(delay: 300.ms, duration: 400.ms),
          ],
        ),
      ),
    );
  }
}
