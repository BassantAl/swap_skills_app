import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:swap_skills_app/core/routes/app_routes.dart';
import 'package:swap_skills_app/features/splash/presentation/views/widgets/splash_view_body.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    manageNavigation();
  }

  Future<void> manageNavigation() {
    return Future.delayed(const Duration(seconds: 2), () {
    if (!mounted) return;
    context.go(AppRoutes.onboardingView);
  });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: const SplashViewBody(),
    );
  }
}
