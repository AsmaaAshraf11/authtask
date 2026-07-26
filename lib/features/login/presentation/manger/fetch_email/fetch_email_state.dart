// features/login/presentation/manger/fetch_email/fetch_email_state.dart
part of 'fetch_email_cubit.dart';

@immutable
sealed class FetchEmailState {}

final class FetchEmailInitial extends FetchEmailState {}
class FetchEmailLoading extends FetchEmailState {}

class FetchEmailFailure extends FetchEmailState {
  final String errMessage;

  FetchEmailFailure(this.errMessage);
}

class FetchEmailSuccess extends FetchEmailState {
  final LoginResult model;

  FetchEmailSuccess(this.model);
}
