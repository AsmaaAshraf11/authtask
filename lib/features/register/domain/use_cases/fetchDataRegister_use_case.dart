// features/register/domain/use_cases/fetchDataRegister_use_case.dart
import 'package:authtask/core/errors/failures.dart';
import 'package:authtask/features/register/data/models/login_model.dart';
import 'package:authtask/features/register/domain/case_input/register_case_input.dart';
import 'package:authtask/features/register/domain/repos/register_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class FetchdataRegisterUseCase {
  final RegisterRepo registerRepo;

  FetchdataRegisterUseCase(this.registerRepo);

  @override
  Future<Either<Failure, LoginResult>> call(
    RegisterCaseInput registerCaseInput) async {
    // TODO: implement call
    return await registerRepo.fetchDataRegister(registerCaseInput);
  }
}

abstract class UseCases<Type, parameter> {
  Future<Either<Failure, Type>> call(parameter p, parameter s);
}
