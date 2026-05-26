import 'package:firebase_auth/firebase_auth.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/signup_usecase.dart';
import '../../features/auth/domain/usecases/reset_password_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';

class DependencyInjection {
  static late final FirebaseAuth firebaseAuth;
  static late final AuthRemoteDataSource authRemoteDataSource;
  static late final AuthRepository authRepository;
  static late final LoginUseCase loginUseCase;
  static late final SignUpUseCase signUpUseCase;
  static late final ResetPasswordUseCase resetPasswordUseCase;
  static late final LogOutUseCase logOutUseCase;
  static late final GetCurrentUserUseCase getCurrentUserUseCase;
  static late final AuthController authController;

  static void init() {
    firebaseAuth = FirebaseAuth.instance;
    authRemoteDataSource = AuthRemoteDataSourceImpl(firebaseAuth: firebaseAuth);
    authRepository = AuthRepositoryImpl(remoteDataSource: authRemoteDataSource);
    loginUseCase = LoginUseCase(authRepository);
    signUpUseCase = SignUpUseCase(authRepository);
    resetPasswordUseCase = ResetPasswordUseCase(authRepository);
    logOutUseCase = LogOutUseCase(authRepository);
    getCurrentUserUseCase = GetCurrentUserUseCase(authRepository);
    authController = AuthController(
      loginUseCase: loginUseCase,
      signUpUseCase: signUpUseCase,
      resetPasswordUseCase: resetPasswordUseCase,
      logOutUseCase: logOutUseCase,
      getCurrentUserUseCase: getCurrentUserUseCase,
    );
  }
}
