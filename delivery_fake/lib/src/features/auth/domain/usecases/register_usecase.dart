import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<UserEntity> call(String email, String name, String password) {
    if (email.isEmpty || name.isEmpty || password.isEmpty) {
      throw Exception("Campos obrigatórios não preenchidos");
    }
    return repository.login(email, name);
  }
}
