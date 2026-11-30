// Flutter 3.50.x marks the umbrella Material import as deprecated.
import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class AuthBackdrop extends StatelessWidget {
  const AuthBackdrop({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: Color(0xFF10131D)),
    child: child,
  );
}

class AuthEntrance extends StatelessWidget {
  const AuthEntrance({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: .97, end: 1),
    duration: const Duration(milliseconds: 280),
    curve: Curves.easeOutCubic,
    child: child,
    builder: (context, value, child) => Opacity(
      opacity: ((value - .97) / .03).clamp(0, 1),
      child: Transform.scale(scale: value, child: child),
    ),
  );
}

class AuthBrand extends StatelessWidget {
  const AuthBrand({super.key});

  @override
  Widget build(BuildContext context) => const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.forum_rounded, color: Color(0xFFB9B6FF), size: 25),
      SizedBox(width: 9),
      Text('SecureTalk', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700, letterSpacing: -.4)),
    ],
  );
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
