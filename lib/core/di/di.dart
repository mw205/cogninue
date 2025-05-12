import "package:cogninue/core/network/dio_config.dart";
import "package:cogninue/features/authentication/data/repos/login_repository_impl.dart";
import "package:cogninue/features/authentication/data/service/login_service.dart";
import "package:get_it/get_it.dart";

late GetIt serviceLocator;
void initServiceLocators() {
  serviceLocator = GetIt.instance;

  serviceLocator.registerLazySingleton<LoginService>(
    () => LoginService(DioConfig.instance.dio),
  );
  serviceLocator.registerLazySingleton<LoginRepositoryImpl>(
    () => LoginRepositoryImpl(loginService: serviceLocator.get<LoginService>()),
  );
}
