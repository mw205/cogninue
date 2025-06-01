import 'package:cogninue/core/data_sources/parent_local_data_sources.dart';
import 'package:cogninue/core/repos/profile_repository.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_an_account_cubit/create_an_account_cubit.dart';
import 'package:cogninue/features/authentication/presentation/view_models/get_started_cubit/get_started_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/confirmation_code_view.dart';
import 'package:cogninue/features/authentication/presentation/views/create_account_steps_view.dart';
import 'package:cogninue/features/authentication/presentation/views/create_an_account_view.dart';
import 'package:cogninue/features/authentication/presentation/views/get_started_view.dart';
import 'package:cogninue/features/authentication/presentation/views/log_in_view.dart';
import 'package:cogninue/features/authentication/presentation/views/register_as_child_view.dart';
import 'package:cogninue/features/authentication/presentation/views/scanner_view.dart';
import 'package:cogninue/features/parent/children/presentation/views/child_details_view.dart';
import 'package:cogninue/features/home/presentation/view_models/children_list_cubit/children_list_cubit.dart';
import 'package:cogninue/features/home/presentation/view_models/home_cubit/home_cubit.dart';
import 'package:cogninue/features/child/home/presentation/views/child_home_view.dart';
import 'package:cogninue/features/home/presentation/views/home_view.dart';
import 'package:cogninue/features/language/presentation/views/select_language_view.dart';
import 'package:cogninue/features/parent/layout/presentation/views/layout_view.dart';
import 'package:cogninue/features/levels/presentation/views/buy_levels_view.dart';
import 'package:cogninue/features/levels/presentation/views/parent_levels_view.dart';
import 'package:cogninue/features/parent/notifications/presentation/views/notifications_view.dart';
import 'package:cogninue/features/parent/payment/presentation/views/add_address_view.dart';
import 'package:cogninue/features/parent/payment/presentation/views/choose_payment_method.dart';
import 'package:cogninue/features/parent/profile/presentation/views/edit_profile_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../features/home/data/repos/children_list_repo.dart';
import '../../features/parent/payment/presentation/views/purchasing_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import '../di/di.dart';

class AppRoutes {
  static List<GetPage> routes = [
    GetPage(
      name: SplashView.id,
      page: () => const SplashView(),
    ),
    GetPage(
      name: SelectLanguageView.id,
      page: () => const SelectLanguageView(),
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
      page: () => BlocProvider<CreateAnAccountCubit>.value(
        value: serviceLocator.get<CreateAnAccountCubit>(),
        child: const CreateAnAccountView(),
      ),
    ),
    GetPage(
      name: ConfirmationCodeView.id,
      page: () => const ConfirmationCodeView(),
    ),
    GetPage(
      name: LogInView.id,
      page: () => LogInView(),
    ),
    GetPage(
      name: CreateAccountStepsView.id,
      page: () => BlocProvider<CreateAnAccountCubit>.value(
        value: serviceLocator.get<CreateAnAccountCubit>(),
        child: const CreateAccountStepsView(),
      ),
    ),
    GetPage(
      name: LayoutView.id,
      page: () => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => HomeCubit(
              serviceLocator.get<ParentLocalDataSource>(),
              serviceLocator.get<ProfileRepository>(),
            )..fetchParentData(),
          ),
          BlocProvider(
            create: (context) => ChildrenListCubit(
              serviceLocator.get<ChildrenListRepo>(),
            )..fetchChildrenList(),
          ),
        ],
        child: const LayoutView(),
      ),
    ),
    GetPage(
      name: ChildDetailsView.id,
      arguments: ["childId"],
      page: () => ChildDetailsView(
        childId: Get.arguments["childId"],
      ),
    ),
    GetPage(
      name: HomeView.id,
      page: () => const HomeView(),
    ),
    GetPage(
      name: ScannerView.id,
      page: () => const ScannerView(),
    ),
    GetPage(
      name: AddPaymentAddressView.id,
      page: () => const AddPaymentAddressView(),
    ),
    GetPage(
      name: ChoosePaymentMethodView.id,
      page: () => const ChoosePaymentMethodView(),
    ),
    GetPage(
      name: PurchasingView.id,
      page: () => const PurchasingView(),
    ),
    GetPage(
      name: EditProfileView.id,
      page: () => const EditProfileView(),
    ),
    GetPage(
      name: ChildHomeView.id,
      page: () => const ChildHomeView(),
    ),
    GetPage(
      name: NotificationsView.id,
      page: () => const NotificationsView(),
    ),
    GetPage(
      name: BuyLevelsView.id,
      page: () => const BuyLevelsView(),
    ),
    GetPage(
      name: ParentsLevelsInfoView.id,
      page: () => const ParentsLevelsInfoView(),
    ),
  ];
}
