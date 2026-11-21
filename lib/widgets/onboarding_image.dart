import 'dart:math';

import 'package:flutter/material.dart';

class OnboardingImage extends StatelessWidget {
  const OnboardingImage({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double topSpace = 40;

        final double size = min(
          220.0,
          min(constraints.maxWidth, max(80.0, constraints.maxHeight - topSpace)),
        );

        return Padding(
          padding: const EdgeInsets.only(top: topSpace),
          child: Center(
            child: ClipOval(
              child: Image.asset(
                imagePath,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.local_florist, size: size / 2),
              ),
            ),
          ),
        );
      },
    );
  }
}