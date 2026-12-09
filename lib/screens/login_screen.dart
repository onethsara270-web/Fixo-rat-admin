import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import '../config/security.dart';
import '../widgets/glass_card.dart';
import '../widgets/glowing_button.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _ctrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _err;

  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final sp = await SharedPreferences.getInstance();
    if (sp.getBool('authed') == true && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _err = null;
    });
    await Future.delayed(const Duration(milliseconds: 450));
    final ok = Security.validateKey(_ctrl.text);
    if (!mounted) return;
    if (ok) {
      final sp = await SharedPreferences.getInstance();
      await sp.setBool('authed', true);
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) => const HomeScreen(),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      );
    } else {
      setState(() {
        _loading = false;
        _err = 'Invalid access key';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppTheme.gradientAccent,
                      boxShadow: [
                        BoxShadow(
                            color: AppTheme.accent.withOpacity(0.5),
                            blurRadius: 30),
                      ],
                    ),
                    child: const Icon(Icons.lock_outline,
                        color: Colors.black, size: 36),
                  ).animate().scale(
                      duration: 600.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 22),
                  Text(
                    'ACCESS CONTROL',
                    style: AppTheme.heading(size: 22, letterSpacing: 4),
                  )
                      .animate()
                      .fadeIn(delay: 150.ms)
                      .slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 6),
                  Text(
                    'Enter your access key to continue',
                    style: AppTheme.body(size: 13),
                  ).animate().fadeIn(delay: 300.ms),
                  const SizedBox(height: 32),
                  GlassCard(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.key,
                            color: AppTheme.accent, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _ctrl,
                            obscureText: _obscure,
                            style: AppTheme.label(size: 15).copyWith(
                              letterSpacing: 2,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: '••••••••••',
                              hintStyle: AppTheme.body(
                                  size: 14,
                                  color: Colors.white24),
                            ),
                            onSubmitted: (_) => _submit(),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppTheme.textDim,
                              size: 20),
                          onPressed: () =>
                              setState(() => _obscure = !_obscure),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 400.ms)
                      .slideY(begin: 0.2, end: 0),
                  if (_err != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Text(
                        _err!,
                        style: AppTheme.body(
                            size: 13,
                            weight: FontWeight.w600,
                            color: const Color(0xFFFF5370)),
                      ).animate().shake(duration: 400.ms),
                    ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: _loading
                        ? const Center(
                            child: CircularProgressIndicator(
                                color: AppTheme.accent),
                          )
                        : GlowingButton(
                            label: 'UNLOCK',
                            icon: Icons.lock_open,
                            onTap: _submit,
                          ),
                  ).animate().fadeIn(delay: 600.ms),
                  const SizedBox(height: 40),
                  Text(
                    '© 2026 FIXO — All rights reserved',
                    style: AppTheme.body(
                        size: 11, color: AppTheme.textDim.withOpacity(0.5)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}