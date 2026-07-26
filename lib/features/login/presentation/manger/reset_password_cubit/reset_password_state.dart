// features/login/presentation/manger/reset_password_cubit/reset_password_state.dart
part of 'reset_password_cubit.dart';

@immutable
sealed class ResetPasswordState {}

final class ResetPasswordInitial extends ResetPasswordState {}
class ResetPasswordLoading extends ResetPasswordState {}

class ResetPasswordFailure extends ResetPasswordState {
  final String errMessage;

  ResetPasswordFailure(this.errMessage);
}

class ResetPasswordSuccess extends ResetPasswordState {
  final LoginResult model;

  ResetPasswordSuccess(this.model);
}