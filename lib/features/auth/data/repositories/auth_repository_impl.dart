import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity?> login(String email, String password) {
    return remoteDataSource.login(email, password);
  }

  @override
  Future<UserEntity?> signUp(String email, String password, String name) {
    return remoteDataSource.signUp(email, password, name);
  }

  @override
  Future<void> logOut() {
    return remoteDataSource.logOut();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) {
    return remoteDataSource.sendPasswordResetEmail(email);
  }

  @override
  Future<UserEntity?> getCurrentUser() {
    return remoteDataSource.getCurrentUser();
  }
}
