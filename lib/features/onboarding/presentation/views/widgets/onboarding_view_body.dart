import 'package:material_ui/material_ui.dart';
import 'package:swap_skills_app/features/onboarding/data/models/onboarding_item_model.dart';
import 'package:swap_skills_app/features/onboarding/presentation/views/widgets/dots_indicator.dart';
import 'package:swap_skills_app/features/onboarding/presentation/views/widgets/onboarding_button.dart';
import 'package:swap_skills_app/features/onboarding/presentation/views/widgets/onboarding_page_view.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late final PageController _pageController;

  int currentPage = 0;

  final List<OnboardingItemModel> pages = [
    const OnboardingItemModel(
      icon: Icons.people_alt_rounded,
      title: 'Discover New Skills',
      description:
          'Explore different skills and find people who can teach you something new.',
    ),
    const OnboardingItemModel(
      icon: Icons.sync_rounded,
      title: 'Share Your Skills',
      description:
          'Exchange your knowledge with others and teach them what you know.',
    ),
    const OnboardingItemModel(
      icon: Icons.rocket_launch_rounded,
      title: 'Grow Together',
      description: 'Connect with learners and develop your skills together.',
    ),
  ];
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: OnboardingPageView(
              controller: _pageController,
              pages: pages,
              onPageChanged: (value) {
                currentPage = value;
                setState(() {});
              },
            ),
          ),
          DotsIndicator(pages: pages.length, currentPage: currentPage),
          const SizedBox(height: 32),

          OnboardingButton(
            pages: pages.length,
            currentPage: currentPage,
            controller: _pageController,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
