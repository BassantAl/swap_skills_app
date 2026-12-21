import 'package:go_router/go_router.dart';
import 'package:swap_skills_app/features/splash/presentation/views/splash_view.dart';

class AppRoutes {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return SplashView();
        },
      ),
    ],
  );
}
