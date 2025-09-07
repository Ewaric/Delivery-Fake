import 'package:get_it/get_it.dart';
import '../features/auth/data/datasources/auth_remote_datasource_impl.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/register_usecase.dart';
import '../features/auth/presentation/controllers/auth_controller.dart.dart';

final sl = GetIt.instance;

class GetIt {
  static get instance => null;
}

Future<void> initInjections() async {
  // Datasource
  sl.registerLazySingleton<AuthRemoteDataSourceImpl>(
    () => AuthRemoteDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<AuthRepositoryImpl>(() => AuthRepositoryImpl(sl()));

  // UseCases
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerLazySingleton<RegisterUseCase>(() => RegisterUseCase(sl()));

  // Controller
  sl.registerFactory<AuthController>(
    () => AuthController(loginUseCase: sl(), registerUseCase: sl()),
  );
}
