import 'package:cogninue/features/register/presentation/views/create_an_account_view.dart';
import 'package:cogninue/features/register/presentation/views/get_started_view.dart';
import 'package:cogninue/features/register/presentation/views/register_as_parent_view.dart';
import 'package:cogninue/features/register/presentation/views/register_as_child_view.dart';
import 'package:cogninue/features/splash/presentation/views/splash_view.dart';
import 'package:get/get.dart';

class AppRoutes {
  static List<GetPage> routes = [
    GetPage(
      name: SplashView.id,
      page: () => const SplashView(),
    ),
    GetPage(
      name: GetStartedView.id,
      page: () => const GetStartedView(),
    ),
    GetPage(
      name: RegisterAsChildView.id,
      page: () => const RegisterAsChildView(),
    ),
    GetPage(
      name: RegisterAsParentView.id,
      page: () => const RegisterAsParentView(),
    ),
    GetPage(
      name: CreateAnAccountView.id,
      page: () => const CreateAnAccountView(),
    ),
  ];
}
