import 'package:flutter/material.dart';
import '../constants/app_images.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child, this.opacity = 0.8});

  final Widget child;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            AppImages.background,
            fit: BoxFit.fill,
           opacity: AlwaysStoppedAnimation(opacity),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}
