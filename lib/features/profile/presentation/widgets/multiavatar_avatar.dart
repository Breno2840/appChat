// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:multiavatar_plus/multiavatar_plus.dart';

class MultiavatarAvatar extends StatelessWidget {
  const MultiavatarAvatar({super.key, required this.seed, this.size = 48});
  final String seed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final svg = multiavatar(seed, transparentBackground: true);
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: const Color(0xFF252D4C),
        borderRadius: BorderRadius.circular(size * .34),
        border: Border.all(color: const Color(0xFF4C4A91), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * .30),
        child: SvgPicture.string(svg, width: size - 4, height: size - 4, fit: BoxFit.cover),
      ),
    );
  }
}
