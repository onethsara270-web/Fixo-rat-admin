import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../config/app_config.dart';
import 'owner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _menu = [
    (Icons.devices, 'Devices', '0 connected'),
    (Icons.screenshot_monitor, 'Screens', 'Live view'),
    (Icons.folder_open, 'Files', 'Browse / upload'),
    (Icons.sms, 'Messages', 'Inbox / send'),
    (Icons.location_on, 'Location', 'Realtime GPS'),
    (Icons.mic, 'Audio', 'Live stream'),
    (Icons.camera_alt, 'Camera', 'Front / rear'),
    (Icons.key, 'Keylog', 'Captured keys'),
    (Icons.contacts, 'Contacts', 'Full list'),
    (Icons.terminal, 'Shell', 'Custom cmd'),
    (Icons.insights, 'Logs', 'Activity feed'),
    (Icons.person, 'Owner', 'Info & links'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FIXO',
                            style: AppTheme.heading(
                                size: 30, letterSpacing: 6),
                          )
                              .animate()
                              .fadeIn()
                              .slideX(begin: -0.2, end: 0),
                          const SizedBox(height: 4),
                          Text(
                            'Welcome back, ${AppConfig.ownerName}',
                            style: AppTheme.body(size: 12),
                          ).animate().fadeIn(delay: 200.ms),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white10,
                          border: Border.all(
                              color: AppTheme.accent.withOpacity(0.4)),
                        ),
                        child: const Icon(Icons.bolt,
                            color: AppTheme.accent, size: 22),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                sliver: SliverGrid.builder(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.25,
                  ),
                  itemCount: _menu.length,
                  itemBuilder: (context, i) {
                    final (icon, title, sub) = _menu[i];
                    return GlassCard(
                      padding: const EdgeInsets.all(14),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (title == 'Owner') {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => const OwnerScreen()),
                            );
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                gradient: AppTheme.gradientAccent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(icon,
                                  color: Colors.black, size: 22),
                            ),
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(title,
                                    style: AppTheme.label(size: 15)),
                                const SizedBox(height: 2),
                                Text(sub,
                                    style: AppTheme.body(size: 11)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                        .animate(delay: (i * 60).ms)
                        .fadeIn(duration: 400.ms)
                        .slideY(
                            begin: 0.3,
                            end: 0,
                            curve: Curves.easeOutCubic);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}