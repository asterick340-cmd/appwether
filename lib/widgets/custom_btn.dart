import 'package:flutter/material.dart';

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.iconColor = Colors.white,
    this.iconSize = 24,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final Color iconColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final child = Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(40),
        borderRadius: BorderRadius.circular(90),
      ),
      child: Center(
        child: Icon(icon, size: iconSize, color: iconColor),
      ),
    );

    if (onTap == null) return child;
    return GestureDetector(onTap: onTap, child: child);
  }
}