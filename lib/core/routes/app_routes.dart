import 'package:go_router/go_router.dart';
import 'package:swap_skills_app/features/main/presentation/views/main_view.dart';
import 'package:swap_skills_app/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:swap_skills_app/features/splash/presentation/views/splash_view.dart';

class AppRoutes {
  static const String onboardingView = '/onboardingView';
  static const String mainView = '/mainView';
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return SplashView();
        },
      ),
      GoRoute(
        path: onboardingView,
        builder: (context, state) {
          return OnboardingView();
        },
      ),
      GoRoute(
        path: mainView,
        builder: (context, state) {
          return MainView();
        },
      ),
    ],
  );
}
