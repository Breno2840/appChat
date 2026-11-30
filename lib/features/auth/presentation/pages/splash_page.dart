// ignore: deprecated_member_use
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/auth_visuals.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _markController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(milliseconds: 1900), () {
      if (mounted) context.go('/login');
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _markController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D1B),
      body: AuthBackdrop(
        child: Center(
          child: AnimatedBuilder(
            animation: CurvedAnimation(
              parent: _markController,
              curve: Curves.easeOutBack,
            ),
            builder: (context, child) {
              final value = _markController.value;
              return Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.scale(
                  scale: .78 + .22 * value,
                  child: child,
                ),
              );
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(27),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF817CFF), Color(0xFF4B50D8), Color(0xFF22B8D2)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6968FF).withValues(alpha: .38),
                        blurRadius: 38,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.forum_rounded, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 22),
                const Text(
                  'SecureTalk',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'CONEXÕES COM MAIS PRIVACIDADE',
                  style: TextStyle(
                    color: Color(0xFF9FA9D2),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 38),
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFF7772F4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
