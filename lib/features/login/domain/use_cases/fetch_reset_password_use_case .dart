// features/login/domain/use_cases/fetch_reset_password_use_case .dart
import 'package:authtask/core/errors/failures.dart';
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/repos/login_repo.dart';
import 'package:dartz/dartz.dart';

class FetchResetPasswordUseCase  extends UseCases <LoginResult, String>{
  final LoginRepo loginRepo;

  FetchResetPasswordUseCase(this.loginRepo);

  @override
  Future<Either<Failure, LoginResult>> call(
    String newPassword) async {
    // TODO: implement call
    return await loginRepo.resetPassword(newPassword);
  }
}

abstract class UseCases<Type, parameter> {
  Future<Either<Failure, Type>> call(parameter p,);
}