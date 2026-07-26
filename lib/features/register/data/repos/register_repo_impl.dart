// features/register/data/repos/register_repo_impl.dart
import 'package:authtask/core/errors/failures.dart';
import 'package:authtask/features/register/data/data_source/register_local_data_source.dart';
import 'package:authtask/features/register/data/models/login_model.dart';
import 'package:authtask/features/register/domain/case_input/register_case_input.dart';
import 'package:authtask/features/register/domain/repos/register_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class RegisterRepoImpl implements RegisterRepo {
  final RegisterLocalDataSource registerLocalDataSource;

  RegisterRepoImpl({required this.registerLocalDataSource});

  @override
  Future<Either<Failure, LoginResult>> fetchDataRegister(
      RegisterCaseInput registerCaseInput) async {
    try {
      var datalogin;
      
      datalogin = await registerLocalDataSource.fetchDataRegister(registerCaseInput: registerCaseInput);
      return right(datalogin);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
