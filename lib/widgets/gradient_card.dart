import 'package:flutter/material.dart';

class GradientCard extends StatelessWidget {
  final Widget child;
  final Color startColor;
  final Color endColor;
  final double borderRadius;

  const GradientCard({
    Key? key,
    required this.child,
    this.startColor = const Color(0xFF1a73e8),
    this.endColor = const Color(0xFF7c3aed),
    this.borderRadius = 16,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [startColor, endColor],
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: startColor.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
