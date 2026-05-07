import 'package:flutter/material.dart';

/// A widget that displays the "Hakeem Elzaman" logo using the provided image.
class HakeemLogo extends StatelessWidget {
  final double size;
  final bool isAnimated;

  const HakeemLogo({
    super.key,
    this.size = 100,
    this.isAnimated = true,
    Color? primaryColor,
    Color? accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'Gemini_Generated_Image_pl43tvpl43tvpl43.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFF5C3A21),
              child: const Icon(Icons.history_edu, color: Colors.white, size: 40),
            );
          },
        ),
      ),
    );
  }
}
