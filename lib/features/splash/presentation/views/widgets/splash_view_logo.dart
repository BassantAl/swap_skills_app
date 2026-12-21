import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:swap_skills_app/core/theme/app_colors.dart';

class SplashViewLogo extends StatelessWidget {
  const SplashViewLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.secondary.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Icon(
        Icons.sync_rounded,
        size: 64,
        color: AppColors.white.withAlpha(230),
      ),
    );
  }
}
