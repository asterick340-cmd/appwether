import 'package:flutter/material.dart';
import 'package:weather_app/utils/text_styles.dart';

class WeatherChip extends StatelessWidget {
  const WeatherChip({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    this.extra,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String? extra;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: Row(
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label, style: AppTextStyle.chipLabel),
          ),
          Text(
            extra != null ? '$value $extra' : value,
            style: AppTextStyle.chipValue,
          ),
        ],
      ),
    );
  }
}