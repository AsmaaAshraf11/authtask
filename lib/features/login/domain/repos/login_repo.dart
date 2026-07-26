// features/login/domain/repos/login_repo.dart
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/case_input/login_case_input.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';

abstract class LoginRepo {
  Future<Either<Failure, LoginResult>> fetchDataLogin(
      LoginCaseInput loginCaseInput);
      Future<Either<Failure, LoginResult>> fetchDataEmail(
      String emailAddress);
      
 Future<Either<Failure, LoginResult>> resetPassword(
      String newPassword);



}
