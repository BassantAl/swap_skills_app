import 'package:material_ui/material_ui.dart';
import 'package:swap_skills_app/features/onboarding/data/models/onboarding_item_model.dart';
import 'package:swap_skills_app/features/onboarding/presentation/views/widgets/onboarding_page_view_item.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({
    super.key,
    required this.controller,
    required this.pages, this.onPageChanged,
  });
  final PageController controller;
  final List<OnboardingItemModel> pages;
  final Function(int)? onPageChanged;
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: pages.length,
      onPageChanged:onPageChanged ,
      itemBuilder: (BuildContext context, int index) {
        return OnboardingPageViewItem(item: pages[index]);
      },
    );
  }
}
