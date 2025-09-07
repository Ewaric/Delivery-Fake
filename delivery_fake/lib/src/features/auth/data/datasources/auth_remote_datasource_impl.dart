import 'package:uuid/uuid.dart';
import '../../domain/entities/user_entity.dart';
import 'auth_remote_datasource.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final _uuid = const Uuid();

  @override
  Future<UserEntity> login(String email, String password) async {
    // Simulação de login (mock)
    await Future.delayed(const Duration(seconds: 1));
    return UserEntity(id: _uuid.v4(), email: email, name: "Usuário Teste");
  }

  @override
  Future<UserEntity> register(
    String name,
    String email,
    String password,
  ) async {
    // Simulação de cadastro (mock)
    await Future.delayed(const Duration(seconds: 1));
    return UserEntity(id: _uuid.v4(), email: email, name: name);
  }
}
