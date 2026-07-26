// features/login/domain/use_cases/fetchDataLogin_use_case.dart
import 'package:authtask/core/errors/failures.dart';
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/case_input/login_case_input.dart';
import 'package:authtask/features/login/domain/repos/login_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class FetchdataloginUseCase {
  final LoginRepo loginRepo;

  FetchdataloginUseCase(this.loginRepo);

  Future<Either<Failure, LoginResult>> call(
    LoginCaseInput loginCaseInput) async {
    // TODO: implement call
    return await loginRepo.fetchDataLogin(loginCaseInput);
  }
}

abstract class UseCases<Type, parameter> {
  Future<Either<Failure, Type>> call(parameter p,);
}
