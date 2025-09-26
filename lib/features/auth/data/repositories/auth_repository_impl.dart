import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AuthUser> login(String email, String password) {
    return remoteDataSource.login(email, password);
  }

  @override
  Future<AuthUser> signup(String email, String password) {
    return remoteDataSource.signup(email, password);
  }

  @override
  Future<void> logout() {
    return remoteDataSource.logout();
  }
}
