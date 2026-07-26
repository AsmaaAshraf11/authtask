// features/register/data/manger/cubit/data_register_state.dart
part of 'data_register_cubit.dart';

@immutable
sealed class DataRegisterState {}

final class DataRegisterInitial extends DataRegisterState {}
class DataRegisLoading extends DataRegisterState {}

class DataRegisFailure extends DataRegisterState {
  final String errMessage;

  DataRegisFailure(this.errMessage);
}

class DataRegisSuccess extends DataRegisterState {
  final LoginResult model;

  DataRegisSuccess(this.model);
}
