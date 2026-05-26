import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignUpUseCase implements UseCase<UserEntity?, SignUpParams> {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  @override
  Future<UserEntity?> call(SignUpParams params) {
    return repository.signUp(params.email, params.password, params.name);
  }
}

class SignUpParams {
  final String email;
  final String password;
  final String name;

  SignUpParams({required this.email, required this.password, required this.name});
}
