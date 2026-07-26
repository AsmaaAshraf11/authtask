// features/register/domain/repos/register_repo.dart
import 'package:authtask/features/register/data/models/login_model.dart';
import 'package:authtask/features/register/domain/case_input/register_case_input.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';

abstract class RegisterRepo {
  Future<Either<Failure, LoginResult>> fetchDataRegister(
      RegisterCaseInput registerCaseInput);
}
