import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../config/app_config.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    for (var i = 1; i <= 100; i++) {
      await Future.delayed(const Duration(milliseconds: 18));
      if (!mounted) return;
      setState(() => _progress = i / 100);
    }
    await Future.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, a, __, c) =>
            FadeTransition(opacity: a, child: c),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTheme.gradientAccent,
                  boxShadow: [
                    BoxShadow(
                        color: AppTheme.accent.withOpacity(0.6),
                        blurRadius: 40,
                        spreadRadius: 4),
                  ],
                ),
                child:
                    const Icon(Icons.bolt, size: 56, color: Colors.black),
              )
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1.05, 1.05),
                      duration: 1500.ms,
                      curve: Curves.easeInOut)
                  .shimmer(duration: 1200.ms, color: Colors.white70),
              const SizedBox(height: 32),
              Text(
                AppConfig.appName,
                style: AppTheme.heading(
                  size: 44,
                  weight: FontWeight.w900,
                  letterSpacing: 10,
                ),
              )
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack),
              const SizedBox(height: 8),
              Text(
                AppConfig.appVersion,
                style: AppTheme.body(size: 12, letterSpacing: 3),
              ).animate().fadeIn(delay: 300.ms, duration: 600.ms),
              const SizedBox(height: 60),
              SizedBox(
                width: 220,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: _progress,
                    minHeight: 5,
                    backgroundColor: Colors.white10,
                    valueColor:
                        const AlwaysStoppedAnimation(AppTheme.accent),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                '${(_progress * 100).toInt()}%',
                style: AppTheme.body(size: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}