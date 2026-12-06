import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Temporary text-based logo. Replace with the real logo image later.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [AppColors.neonGreen, AppColors.cyan],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Icon(Icons.bolt, color: AppColors.onAccent, size: 26),
        ),
        const SizedBox(width: 10),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'TOP-UP ',
                style: TextStyle(color: AppColors.textPrimary),
              ),
              TextSpan(
                text: 'CENTER',
                style: TextStyle(color: AppColors.neonGreen),
              ),
            ],
          ),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}
