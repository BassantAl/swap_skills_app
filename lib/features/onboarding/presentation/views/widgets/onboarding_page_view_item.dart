
import 'package:material_ui/material_ui.dart';
import 'package:swap_skills_app/features/onboarding/data/models/onboarding_item_model.dart';

class OnboardingPageViewItem extends StatelessWidget {
  const OnboardingPageViewItem({super.key, required this.item});
  final OnboardingItemModel item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 260,
          height: 260,
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(item.icon, size: 100, color: colorScheme.primary),
          ),
        ),

        const SizedBox(height: 48),

        Text(
          item.title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          item.description,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
