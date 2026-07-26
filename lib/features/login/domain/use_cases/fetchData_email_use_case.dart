// features/login/domain/use_cases/fetchData_email_use_case.dart
import 'package:authtask/core/errors/failures.dart';
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/repos/login_repo.dart';
import 'package:dartz/dartz.dart';

class FetchdataEmailUseCase extends UseCases <LoginResult, String>{
  final LoginRepo loginRepo;

  FetchdataEmailUseCase(this.loginRepo);

  @override
  Future<Either<Failure, LoginResult>> call(
    String emailAddress) async {
    // TODO: implement call
    return await loginRepo.fetchDataEmail(emailAddress);
  }
}

abstract class UseCases<Type, parameter> {
  Future<Either<Failure, Type>> call(parameter p,);
}
