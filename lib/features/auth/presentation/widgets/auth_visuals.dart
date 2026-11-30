// Flutter 3.50.x marks the umbrella Material import as deprecated.
// ignore: deprecated_member_use
import 'dart:math' as math;

import 'package:flutter/material.dart';

class AuthBackdrop extends StatefulWidget {
  const AuthBackdrop({required this.child, super.key});

  final Widget child;

  @override
  State<AuthBackdrop> createState() => _AuthBackdropState();
}

class _AuthBackdropState extends State<AuthBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF080D1B), Color(0xFF101A35), Color(0xFF090F20)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => CustomPaint(
              painter: _AuthGlowPainter(_controller.value),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _AuthGlowPainter extends CustomPainter {
  const _AuthGlowPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final phase = progress * math.pi * 2;
    final blobs = [
      (Offset(size.width * (.12 + .035 * math.sin(phase)), size.height * .12),
          190.0, const Color(0xFF5148D8)),
      (Offset(size.width * (.92 + .025 * math.cos(phase)), size.height * .48),
          230.0, const Color(0xFF087E9C)),
      (Offset(size.width * .24, size.height * (.92 + .025 * math.sin(phase))),
          180.0, const Color(0xFF3431A0)),
    ];

    for (final blob in blobs) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [blob.$3.withValues(alpha: .22), blob.$3.withValues(alpha: 0)],
        ).createShader(Rect.fromCircle(center: blob.$1, radius: blob.$2));
      canvas.drawCircle(blob.$1, blob.$2, paint);
    }

    final linePaint = Paint()
      ..color = const Color(0xFF9BA8FF).withValues(alpha: .035)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 5; i++) {
      final radius = 90.0 + i * 38;
      canvas.drawCircle(
        Offset(size.width * .88, size.height * .08),
        radius,
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AuthGlowPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class AuthEntrance extends StatelessWidget {
  const AuthEntrance({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 22 * (1 - value)),
          child: child,
        ),
      ),
    );
  }
}

class AuthBrand extends StatelessWidget {
  const AuthBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF817CFF), Color(0xFF4B50D8), Color(0xFF22B8D2)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6968FF).withValues(alpha: .32),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.forum_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'SecureTalk',
          style: TextStyle(
            color: Colors.white,
            fontSize: 21,
            fontWeight: FontWeight.w800,
            letterSpacing: -.65,
          ),
        ),
      ],
    );
  }
}

class AuthEyebrow extends StatelessWidget {
  const AuthEyebrow({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: const BoxDecoration(
            color: Color(0xFF55D6CF),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: Color(0xFF9FA9D2),
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.7,
          ),
        ),
      ],
    );
  }
}
