import 'package:cogninue/features/register/presentation/views/log_in_view.dart';
import 'package:cogninue/features/register/presentation/views/confirmation_code_view.dart';
import 'package:cogninue/features/register/presentation/views/create_an_account_view.dart';
import 'package:cogninue/features/register/presentation/views/get_started_view.dart';
import 'package:cogninue/features/register/presentation/views/register_as_parent_view.dart';
import 'package:cogninue/features/register/presentation/views/register_as_child_view.dart';
import 'package:cogninue/features/register/presentation/views/step_1_view.dart';
import 'package:cogninue/features/register/presentation/views/step_2_view.dart';
import 'package:cogninue/features/register/presentation/views/step_3_view.dart';
import 'package:cogninue/features/register/presentation/views/step_4_view.dart';
import 'package:cogninue/features/register/presentation/views/step_5_view.dart';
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
    GetPage(
      name: ConfirmationCodeView.id,
      page: () => const ConfirmationCodeView(),
    ),
    GetPage(
      name: LogInView.id,
      page: () => const LogInView(),
    ),
    GetPage(
      name: Step1View.id,
      page: () => const Step1View(),
    ),
    GetPage(
      name: Step2View.id,
      page: () => const Step2View(),
    ),
    GetPage(
      name: Step3View.id,
      page: () => const Step3View(),
    ),
    GetPage(
      name: Step4View.id,
      page: () => const Step4View(),
    ),
    GetPage(
      name: Step5View.id,
      page: () => const Step5View(),
    ),
  ];
}
