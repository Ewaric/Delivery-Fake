import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthController {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthController({required this.loginUseCase, required this.registerUseCase});

  Future<UserEntity?> login(String email, String password) async {
    try {
      return await loginUseCase(email, password);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserEntity?> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      return await registerUseCase(name, email, password);
    } catch (e) {
      rethrow;
    }
  }
}
