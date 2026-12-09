import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../config/app_config.dart';

class OwnerScreen extends StatelessWidget {
  const OwnerScreen({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_ios,
                          color: AppTheme.textPrimary),
                    ),
                    Text(
                      'OWNER',
                      style: AppTheme.heading(
                          size: 18, letterSpacing: 4),
                    ),
                  ],
                ).animate().fadeIn(),
                const SizedBox(height: 16),
                Center(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppTheme.gradientAccent,
                      boxShadow: [
                        BoxShadow(
                            color: AppTheme.accent.withOpacity(0.5),
                            blurRadius: 40,
                            spreadRadius: 4),
                      ],
                    ),
                    child: const Icon(Icons.person,
                        size: 64, color: Colors.black),
                  )
                      .animate()
                      .scale(
                          duration: 700.ms,
                          curve: Curves.easeOutBack)
                      .shimmer(duration: 1500.ms),
                ),
                const SizedBox(height: 20),
                Text(
                  AppConfig.ownerName,
                  textAlign: TextAlign.center,
                  style: AppTheme.heading(size: 26),
                )
                    .animate()
                    .fadeIn(delay: 200.ms)
                    .slideY(begin: 0.2, end: 0),
                const SizedBox(height: 6),
                Text(
                  'Developer • Creator of FIXO',
                  textAlign: TextAlign.center,
                  style: AppTheme.body(size: 12),
                ).animate().fadeIn(delay: 350.ms),
                const SizedBox(height: 30),
                GlassCard(
                  child: Column(
                    children: [
                      _tile(Icons.phone, 'Contact',
                          AppConfig.contactNumber,
                          onTap: () =>
                              _open('tel:${AppConfig.contactNumber}')),
                      const SizedBox(height: 12),
                      _tile(Icons.chat, 'WhatsApp Channel',
                          'Tap to open',
                          onTap: () => _open(AppConfig.whatsappUrl)),
                      const SizedBox(height: 12),
                      _tile(Icons.send, 'Telegram Channel',
                          'Tap to open',
                          onTap: () => _open(AppConfig.telegramUrl)),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(delay: 500.ms)
                    .slideY(begin: 0.3, end: 0),
                const SizedBox(height: 30),
                Text(
                  '© 2026 ${AppConfig.ownerName}',
                  textAlign: TextAlign.center,
                  style: AppTheme.body(
                      size: 11, color: AppTheme.textDim.withOpacity(0.5)),
                ).animate().fadeIn(delay: 700.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String label, String sub,
      {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppTheme.accent, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTheme.label(size: 14)),
                  const SizedBox(height: 2),
                  Text(sub,
                      style: AppTheme.body(size: 11),
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 14, color: AppTheme.textDim),
          ],
        ),
      ),
    );
  }
}