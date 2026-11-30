// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class AuthBackdrop extends StatelessWidget {
  const AuthBackdrop({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) => ColoredBox(color: Theme.of(context).scaffoldBackgroundColor, child: child);
}

class AuthEntrance extends StatelessWidget {
  const AuthEntrance({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: .985, end: 1),
    duration: const Duration(milliseconds: 240),
    curve: Curves.easeOutCubic,
    child: child,
    builder: (context, value, child) => Opacity(
      opacity: ((value - .985) / .015).clamp(0, 1),
      child: Transform.scale(scale: value, child: child),
    ),
  );
}

class AuthBrand extends StatelessWidget {
  const AuthBrand({super.key});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.forum_rounded, color: colors.primary, size: 25),
      const SizedBox(width: 9),
      Text('SecureTalk', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
    ]);
  }
}

class AuthEyebrow extends StatelessWidget {
  const AuthEyebrow({required this.label, super.key});
  final String label;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 7, height: 7, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle)),
    const SizedBox(width: 8),
    Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Theme.of(context).colorScheme.primary)),
  ]);
}
