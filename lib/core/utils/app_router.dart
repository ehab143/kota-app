import 'package:go_router/go_router.dart';
import 'package:kota_app/features/authentication/presentation/views/login_view.dart';
import 'package:kota_app/features/authentication/presentation/views/register_view.dart';
import 'package:kota_app/features/create_meal/presentation/views/create_meal_view.dart';
import 'package:kota_app/features/landing/presentation/views/landing_view.dart';
import 'package:kota_app/features/splash/presentation/views/splash_view.dart';

abstract class AppRouter {
  static const kLandingView = '/LandingView';
  static const kRegisterView = '/RegisterView';
  static const kLoginView = '/LoginView';
  static const kCreateMealView = '/CreateMealView';

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),

      GoRoute(path: kLandingView, builder: (context, state) => LandingView()),
      GoRoute(path: kRegisterView, builder: (context, state) => RegisterView()),
      GoRoute(path: kLoginView, builder: (context, state) => LoginView()),
      GoRoute(
        path: kCreateMealView,
        builder: (context, state) => CreateMealView(),
      ),
    ],
  );
}
