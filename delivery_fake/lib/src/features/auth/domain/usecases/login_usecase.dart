import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity> call(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      throw Exception("Campos obrigatórios não preenchidos");
    }
    return repository.login(email, password);
  }
}
