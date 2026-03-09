import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class CategoryBadge extends StatelessWidget {
  final String category;
  final bool small;

  const CategoryBadge({super.key, required this.category, this.small = false});

  @override
  Widget build(BuildContext context) {
    final color =
        AppConstants.categoryColors[category] ?? AppConstants.categoryColors['Other']!;
    final emoji = AppConstants.categoryEmojis[category] ?? '📍';

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 10,
        vertical: small ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: TextStyle(fontSize: small ? 11 : 13)),
          const SizedBox(width: 4),
          Text(
            category,
            style: TextStyle(
              fontSize: small ? 11 : 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
