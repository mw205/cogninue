import "package:cogninue/core/data_sources/parent_local_data_sources.dart";
import "package:cogninue/core/network/dio_config.dart";
import "package:cogninue/features/authentication/data/data_sources/login_service.dart";
import "package:cogninue/features/authentication/data/data_sources/verify_code_service.dart";
import "package:cogninue/features/authentication/data/repos/login_repository_impl.dart";
import "package:cogninue/features/authentication/data/repos/register_child_repository.dart";
import "package:cogninue/features/authentication/data/repos/register_child_repository_impl.dart";
import "package:get_it/get_it.dart";

import "../../features/authentication/data/data_sources/login_as_child_service.dart";
import "../../features/authentication/data/repos/login_repository.dart";

late GetIt serviceLocator;
void initServiceLocators() {
  serviceLocator = GetIt.instance;

  serviceLocator.registerLazySingleton<ParentLocalDataSource>(
    () => ParentLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<LoginService>(
    () => LoginService(
      dio: DioConfig.instance.dio,
      dataSource: serviceLocator.get<ParentLocalDataSource>(),
    ),
  );
  serviceLocator.registerLazySingleton<VerifyCodeService>(
    () => VerifyCodeService(DioConfig.instance.dio),
  );
  serviceLocator.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(
      loginService: serviceLocator.get<LoginService>(),
      verifyCodeService: serviceLocator.get<VerifyCodeService>(),
    ),
  );
  serviceLocator.registerLazySingleton<RegisterChildRepository>(
    () =>
        RegisterChildRepositoryImpl(serviceLocator.get<LoginAsChildService>()),
  );
  serviceLocator.registerLazySingleton<LoginAsChildService>(
    () => LoginAsChildService(DioConfig.instance.dio),
  );
}
