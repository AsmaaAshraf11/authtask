// core/use_cases/use_case.dart
import 'package:authtask/core/errors/failures.dart';
import 'package:dartz/dartz.dart';


abstract class UseCase<Type, Param> {
  Future<Either<Failure, Type>> call([Param param]);
}

class NoParam {}
