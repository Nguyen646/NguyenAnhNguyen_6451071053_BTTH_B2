import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class LogOutUseCase implements UseCase<void, NoParams> {
  final AuthRepository repository;

  LogOutUseCase(this.repository);

  @override
  Future<void> call(NoParams params) {
    return repository.logOut();
  }
}
