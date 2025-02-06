import 'package:cogninue/features/register/presentation/view_models/create_an_account_cubit/create_an_account_cubit.dart';
import 'package:cogninue/features/register/presentation/view_models/cubit/create_account_steps_cubit.dart';
import 'package:cogninue/features/register/presentation/view_models/get_started_cubit/get_started_cubit.dart';
import 'package:cogninue/features/register/presentation/views/confirmation_code_view.dart';
import 'package:cogninue/features/register/presentation/views/create_account_steps_view.dart';
import 'package:cogninue/features/register/presentation/views/create_an_account_view.dart';
import 'package:cogninue/features/register/presentation/views/get_started_view.dart';
import 'package:cogninue/features/register/presentation/views/log_in_view.dart';
import 'package:cogninue/features/register/presentation/views/register_as_child_view.dart';
import 'package:cogninue/features/splash/presentation/views/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class AppRoutes {
  static List<GetPage> routes = [
    GetPage(
      name: SplashView.id,
      page: () => const SplashView(),
    ),
    GetPage(
      name: GetStartedView.id,
      page: () => BlocProvider(
        create: (context) => GetStartedCubit(),
        child: const GetStartedView(),
      ),
    ),
    GetPage(
      name: RegisterAsChildView.id,
      page: () => const RegisterAsChildView(),
    ),
    GetPage(
      name: CreateAnAccountView.id,
      page: () => BlocProvider(
        create: (context) => CreateAnAccountCubit()..checkUserInput(),
        child: const CreateAnAccountView(),
      ),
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
      name: CreateAccountStepsView.id,
      page: () => BlocProvider(
        create: (context) => CreateAccountStepsCubit(),
        child: const CreateAccountStepsView(),
      ),
    ),
  ];
}
