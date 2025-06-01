import "package:cogninue/core/data_sources/children_local_data_source.dart";
import "package:cogninue/core/data_sources/parent_local_data_sources.dart";
import "package:cogninue/core/network/dio_config.dart";
import "package:cogninue/core/repos/media_repository.dart";
import "package:cogninue/core/repos/profile_repository.dart";
import "package:cogninue/core/service/media_service.dart";
import "package:cogninue/core/service/profile_service.dart";
import "package:cogninue/features/authentication/data/data_sources/auth_service.dart";
import "package:cogninue/features/authentication/data/data_sources/verify_code_service.dart";
import "package:cogninue/features/authentication/data/repos/auth_repository_impl.dart";
import "package:cogninue/features/authentication/data/repos/register_child_repository.dart";
import "package:cogninue/features/authentication/data/repos/register_child_repository_impl.dart";
import "package:cogninue/features/home/data/data_sources/children_list_remote_data_source.dart";
import "package:cogninue/features/home/data/repos/children_list_repo.dart";
import "package:get_it/get_it.dart";

import "../../features/authentication/data/data_sources/login_as_child_service.dart";
import "../../features/authentication/data/repos/auth_repository.dart";
import "../../features/authentication/presentation/view_models/create_an_account_cubit/create_an_account_cubit.dart";
import "../../features/parent/children/data/child_remote_data_source.dart";
import "../../features/parent/children/data/repos/child_repository.dart";
import "../data_sources/logged_in_child_local_data_source.dart";

late GetIt serviceLocator;
void initServiceLocators() {
  serviceLocator = GetIt.instance;

  serviceLocator.registerLazySingleton<ParentLocalDataSource>(
    () => ParentLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<AuthService>(
    () => AuthService(
      dio: DioConfig.instance.dio,
      dataSource: serviceLocator.get<ParentLocalDataSource>(),
    ),
  );
  serviceLocator.registerLazySingleton<MediaService>(
    () => MediaService(DioConfig.instance.dio),
  );
  serviceLocator.registerLazySingleton<ProfileService>(
    () => ProfileService(DioConfig.instance.dio),
  );

  serviceLocator.registerLazySingleton<MediaRepository>(
    () => MediaRepositoryImpl(
      serviceLocator.get<MediaService>(),
    ),
  );
  serviceLocator.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      profileService: serviceLocator.get<ProfileService>(),
    ),
  );
  serviceLocator.registerLazySingleton<VerifyCodeService>(
    () => VerifyCodeService(DioConfig.instance.dio),
  );
  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      loginService: serviceLocator.get<AuthService>(),
      verifyCodeService: serviceLocator.get<VerifyCodeService>(),
    ),
  );
  serviceLocator.registerLazySingleton<RegisterChildRepository>(
    () => RegisterChildRepositoryImpl(
      serviceLocator.get<LoginAsChildService>(),
      serviceLocator.get<LoggedInChildLocalDataSource>(),
    ),
  );
  serviceLocator.registerLazySingleton<LoginAsChildService>(
    () => LoginAsChildService(DioConfig.instance.dio),
  );
  // Register CreateAnAccountCubit as a singleton to share its state across views
  serviceLocator.registerLazySingleton<CreateAnAccountCubit>(
    () => CreateAnAccountCubit(
      serviceLocator.get<AuthRepository>(),
      serviceLocator.get<MediaRepository>(),
      serviceLocator.get<ProfileRepository>(),
    ),
  );
  serviceLocator.registerLazySingleton<ChildrenListRemoteDataSource>(
    () => ChildrenListRemoteDataSource(DioConfig.instance.dio),
  );
  serviceLocator.registerLazySingleton<ChildrenLocalDataSource>(
    () => ChildrenLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<ChildrenListRepo>(
    () => ChildrenListRepoImpl(
      serviceLocator.get<ChildrenListRemoteDataSource>(),
      serviceLocator.get<ChildrenLocalDataSource>(),
    ),
  );

  serviceLocator.registerLazySingleton<LoggedInChildLocalDataSource>(
    () => LoggedInChildLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<ChildRemoteDataSource>(
    () => ChildRemoteDataSource(DioConfig.instance.dio),
  );
  serviceLocator.registerLazySingleton<ChildRepository>(
    () => ChildRepositoryImpl(
      childRemoteDataSource: serviceLocator.get<ChildRemoteDataSource>(),
      loggedInChildLocalDataSource:
          serviceLocator.get<LoggedInChildLocalDataSource>(),
      childrenLocalDataSource: serviceLocator.get<ChildrenLocalDataSource>(),
    ),
  );
}
