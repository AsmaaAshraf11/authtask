// features/login/data/repos/login_repo_impl.dart
import 'package:authtask/core/errors/failures.dart';
import 'package:authtask/features/login/data/data_source/login_local_data_source.dart';
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/case_input/login_case_input.dart';
import 'package:authtask/features/login/domain/repos/login_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class LoginRepoImpl implements LoginRepo {
  final LoginLocalDataSource loginLocalDataSource;

  LoginRepoImpl({required this.loginLocalDataSource});

  @override
  Future<Either<Failure, LoginResult>> fetchDataLogin(
      LoginCaseInput loginCaseInput) async {
    try {
      var datalogin;
      
      datalogin = await loginLocalDataSource.fetchDataLogin(loginCaseInput: loginCaseInput);
      return right(datalogin);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, LoginResult>> fetchDataEmail(String emailAddress)async {
 try {
      var datalogin;
      
      datalogin = await loginLocalDataSource.fetchDataEmail(emailAddress: emailAddress);
      return right(datalogin);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }  }
  
  @override
  Future<Either<Failure, LoginResult>> resetPassword(String newPassword)async {
   try {
      var data;
      
      data = await loginLocalDataSource.fetchNewPassword(newPassword: newPassword);
      return right(data);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    } 
  }
  
  
}
