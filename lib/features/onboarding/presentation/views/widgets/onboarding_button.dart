import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:swap_skills_app/core/routes/app_routes.dart';

class OnboardingButton extends StatelessWidget {
  const OnboardingButton({
    super.key,
    required this.currentPage,
    required this.controller,
    required this.pages,
  });
  final int pages;
  final int currentPage;
  final PageController controller;
  @override
  Widget build(BuildContext context) {
    bool lastIndex = currentPage == pages - 1;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton(
        onPressed: () {
          !lastIndex ? navigateToNextPage() : context.go(AppRoutes.mainView);
        },
        child: Text(lastIndex ? 'Get Started' : 'Next'),
      ),
    );
  }

  void navigateToNextPage() async {
    controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }
}
