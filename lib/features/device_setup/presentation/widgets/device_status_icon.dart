import 'package:flutter/material.dart';

class DeviceStatusIcon extends StatelessWidget {
  const DeviceStatusIcon({
    super.key,
    required this.icon,
    required this.color,
    this.size = 64,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(icon, color: color, size: size * 0.5),
    );
  }
}
